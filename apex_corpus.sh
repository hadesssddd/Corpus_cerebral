#!/data/data/com.termux/files/usr/bin/bash
# apex_corpus.sh 2.2.1 - Nucleo APEX endurecido (extraccion, scoring IDF, replica, protocolo).
set -Eeuo pipefail
export LC_ALL=C
IFS=$'\n\t'
umask 077

# --- Configuracion acotada por entorno ---
MAX_FILE_BYTES=${APEX_MAX_FILE_BYTES:-8388608}          # 8 MiB por archivo fuente
MAX_DOCX_XML_BYTES=${APEX_MAX_DOCX_XML_BYTES:-16777216} # 16 MiB descomprimido (anti Zip-Bomb)
MAX_LLM_RESP_BYTES=${APEX_MAX_LLM_RESP_BYTES:-2097152}  # 2 MiB respuesta LLM (anti chunked DoS)
MAX_UNIT_CHARS=${APEX_MAX_UNIT_CHARS:-1400}
TOPN=${APEX_TOP:-12}
KEEP_PER_DOC=${APEX_KEEP:-240}
MIN_SCORE=${APEX_MIN_SCORE:-0}
DEDUP_JACCARD=${APEX_DEDUP_JACCARD:-0.78}
INCREMENTAL=0
CMD_TIMEOUT=${APEX_TIMEOUT:-120}
SELFPATH=$(realpath -m -- "$0")

# --- Utilidades ---
die()  { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
warn() { printf '[apex:warn] %s\n' "$*" >&2; }
note() { printf '[apex] %s\n' "$*" >&2; }
need() { command -v -- "$1" >/dev/null 2>&1 || die "dependencia ausente: $1 (pkg install -y $1)"; }

is_uint() { [[ $1 =~ ^[0-9]+$ ]]; }
is_num()  { [[ $1 =~ ^[0-9]+(\.[0-9]+)?$ ]]; }

is_safe_rel() {
  local p=$1
  [[ -n $p ]] || return 1
  [[ $p != /* ]] || return 1
  [[ $p != *$'\t'* && $p != *$'\n'* && $p != *$'\r'* ]] || return 1
  [[ $p != ".." && $p != ../* && $p != */../* && $p != */.. ]] || return 1
  return 0
}

cleanup() {
  if [[ -n ${LOCK_OWNED:-} && $LOCK_OWNED == 1 && -n ${LOCKDIR:-} && -d ${LOCKDIR:-} ]]; then
    rm -f -- "$LOCKDIR/pid" 2>/dev/null || true
    rmdir -- "$LOCKDIR" 2>/dev/null || true
  fi
  if [[ -n ${TMP:-} && -d ${TMP:-} ]]; then
    rm -f -- "$TMP"/.conv.* "$TMP"/.norm.* "$TMP"/.curl.* "$TMP"/.stage.* \
             "$TMP"/llm.req.json "$TMP"/llm.resp.json "$TMP"/llm.context.txt \
             "$TMP"/ev.tsv "$TMP"/valid_hashes.txt 2>/dev/null || true
  fi
  if [[ -n ${WS:-} && -d ${WS:-} ]]; then
    rm -rf -- "$WS"/.lock.stale.* 2>/dev/null || true
  fi
}
trap cleanup EXIT
trap 'die "interrumpido por senal"' INT TERM HUP

setup() {
  local r=${1:-$PWD}
  [[ -e $r ]] || die "raiz inexistente: $r"
  ROOT=$(realpath -m -- "$r") || die "raiz no canonicalizable"
  [[ -d $ROOT ]] || die "no es directorio: $ROOT"
  [[ $ROOT != "/" ]] || die "raiz insegura: /"

  WS="$ROOT/.apex"
  [[ ! -L $WS ]] || die "workspace inseguro (symlink): $WS"
  TMP="$WS/tmp"; TEXT="$WS/text"; UNITS="$WS/units"; OUT="$WS/out"; LIB="$WS/lib"; CACHE="$WS/cache"
  MAP="$WS/map.tsv"
  LOCKDIR="$WS/lock"
  LOCK_OWNED=0

  local d
  for d in "$WS" "$TMP" "$TEXT" "$UNITS" "$OUT" "$LIB" "$CACHE"; do
    [[ ! -L $d ]] || die "directorio de trabajo es symlink: $d"
    mkdir -p -- "$d"
    chmod 700 -- "$d"
  done
  install_lib
}

in_root() {
  local p=$1 cp
  if [[ $p == "$ROOT"/* && $p != */../* && $p != */.. && $p != */./* ]]; then
    return 0
  fi
  cp=$(realpath -m -- "$p" 2>/dev/null) || return 1
  [[ $cp == "$ROOT"/* ]]
}

check_tmp_space() {
  local avail_kib
  avail_kib=$(df -Pk -- "$TMP" 2>/dev/null | gawk 'NR==2 { print $4 }')
  if [[ -n $avail_kib ]] && is_uint "$avail_kib"; then
    (( avail_kib >= 4096 )) || die "espacio insuficiente en $TMP (${avail_kib} KiB < 4096 KiB)"
  fi
}

pid_alive() {
  local p=$1 err
  [[ -n $p && $p =~ ^[0-9]+$ ]] || return 1
  if kill -0 "$p" 2>/dev/null; then
    return 0
  fi
  err=$(kill -0 "$p" 2>&1 || true)
  if [[ $err == *"Operation not permitted"* || $err == *"EPERM"* || -e "/proc/$p" ]]; then
    return 0
  fi
  return 1
}

lock() {
  local attempt=0 oldpid="" stale=""
  while (( attempt < 3 )); do
    attempt=$(( attempt + 1 ))
    if mkdir -- "$LOCKDIR" 2>/dev/null; then
      printf '%s\n' "$$" > "$LOCKDIR/pid"
      LOCK_OWNED=1
      return 0
    fi
    oldpid=""
    [[ -f $LOCKDIR/pid ]] && oldpid=$(cat -- "$LOCKDIR/pid" 2>/dev/null || true)
    if [[ -n $oldpid && $oldpid =~ ^[0-9]+$ ]]; then
      if ! pid_alive "$oldpid"; then
        stale="$WS/.lock.stale.$$.$attempt"
        if mv -- "$LOCKDIR" "$stale" 2>/dev/null; then
          warn "eliminando lock obsoleto de PID muerto ($oldpid)"
          rm -rf -- "$stale" 2>/dev/null || true
          continue
        fi
        sleep 0.1
        continue
      fi
    fi
    die "otra instancia en ejecucion (PID=${oldpid:-desconocido}, lock=$LOCKDIR)"
  done
  die "no se pudo adquirir lock tras reintentos ($LOCKDIR)"
}

install_lib() {
  cat > "$LIB/norm.awk" <<'AWK'
BEGIN { first=1; blank=0 }
{
  if (first) { sub(/^\357\273\277/, ""); first=0 }
  sub(/\r$/, "")
  gsub(/\000/, "")
  sub(/[ \t]+$/, "")
  if ($0 ~ /^[ \t]*$/) {
    if (blank) next
    blank=1
    print ""
    next
  }
  blank=0
  print
}
AWK

  cat > "$LIB/flat.awk" <<'AWK'
# Normalizacion UTF-8 espanol/latin -> ASCII minusculas sin depender de iconv.
BEGIN {
  map["\303\241"]="a"; map["\303\201"]="a"
  map["\303\240"]="a"; map["\303\200"]="a"
  map["\303\244"]="a"; map["\303\204"]="a"
  map["\303\242"]="a"; map["\303\202"]="a"
  map["\303\243"]="a"; map["\303\203"]="a"
  map["\303\251"]="e"; map["\303\211"]="e"
  map["\303\250"]="e"; map["\303\210"]="e"
  map["\303\253"]="e"; map["\303\213"]="e"
  map["\303\252"]="e"; map["\303\212"]="e"
  map["\303\255"]="i"; map["\303\215"]="i"
  map["\303\254"]="i"; map["\303\214"]="i"
  map["\303\257"]="i"; map["\303\217"]="i"
  map["\303\256"]="i"; map["\303\216"]="i"
  map["\303\263"]="o"; map["\303\223"]="o"
  map["\303\262"]="o"; map["\303\222"]="o"
  map["\303\266"]="o"; map["\303\226"]="o"
  map["\303\264"]="o"; map["\303\224"]="o"
  map["\303\265"]="o"; map["\303\225"]="o"
  map["\303\272"]="u"; map["\303\232"]="u"
  map["\303\271"]="u"; map["\303\231"]="u"
  map["\303\274"]="u"; map["\303\234"]="u"
  map["\303\273"]="u"; map["\303\233"]="u"
  map["\303\261"]="n"; map["\303\221"]="n"
  map["\303\247"]="c"; map["\303\207"]="c"
  map["\303\275"]="y"; map["\303\235"]="y"
  map["\303\277"]="y"; map["\303\237"]="ss"
  # Comillas/guiones tipograficos UTF-8 -> ASCII
  map["\342\200\230"]="'"; map["\342\200\231"]="'"
  map["\342\200\234"]="\""; map["\342\200\235"]="\""
  map["\342\200\223"]="-"; map["\342\200\224"]="-"
  map["\342\200\246"]="..."; map["\302\253"]="\""; map["\302\273"]="\""
  map["\302\240"]=" "
}
{
  s = $0
  for (k in map) if (index(s, k) > 0) gsub(k, map[k], s)
  s = tolower(s)
  for (bi = 192; bi <= 255; bi++) { ch = sprintf("%c", bi); if (index(s, ch) > 0) gsub(ch, " ", s) }
  print s
}
AWK

  cat > "$LIB/docx.awk" <<'AWK'
# Extractor XML de WordprocessingML con decodificador de entidades de una sola pasada.
function decode_entities(s,   out, rest, ent, code) {
  out = ""
  rest = s
  while (match(rest, /&(#x[0-9A-Fa-f]+|#[0-9]+|lt|gt|quot|apos|amp);/)) {
    out = out substr(rest, 1, RSTART - 1)
    ent = substr(rest, RSTART + 1, RLENGTH - 2)
    if (ent == "lt") out = out "<"
    else if (ent == "gt") out = out ">"
    else if (ent == "quot") out = out "\""
    else if (ent == "apos") out = out "'"
    else if (ent == "amp") out = out "&"
    else {
      if (substr(ent, 1, 2) == "#x") code = strtonum("0" substr(ent, 2))
      else code = substr(ent, 2) + 0
      if (code == 160) out = out " "
      else if (code == 8216 || code == 8217) out = out "'"
      else if (code == 8220 || code == 8221 || code == 171 || code == 187) out = out "\""
      else if (code == 8211 || code == 8212) out = out "-"
      else if (code == 8230) out = out "..."
      else if (code >= 32 && code <= 126) out = out sprintf("%c", code)
      else out = out " "
    }
    rest = substr(rest, RSTART + RLENGTH)
  }
  return out rest
}
BEGIN { RS = "</w:p>"; ORS = "\n"; NL = sprintf("%c", 10) }
{
  rec = $0
  if (match(rec, /<w:p([ \t>]|$)/)) rec = substr(rec, RSTART)
  gsub(/<w:tab[^>]*>/, "\t", rec)
  gsub(/<w:(br|cr)[^>]*>/, NL, rec)
  gsub(/<[^>]*>/, "", rec)
  rec = decode_entities(rec)
  sub(/^[ \t]+/, "", rec)
  sub(/[ \t]+$/, "", rec)
  if (rec != "") print rec
}
AWK

  cat > "$LIB/html.awk" <<'AWK'
# Extractor HTML insensible a mayusculas; elimina comentarios, script, style, noscript, svg.
# Decodificacion en una sola pasada y recuperacion ante tags autocerrados o no cerrados.
function decode_html(s,   out, rest, ent, code) {
  out = ""
  rest = s
  while (match(rest, /&(#x[0-9A-Fa-f]+|#[0-9]+|lt|gt|quot|apos|nbsp|amp);/)) {
    out = out substr(rest, 1, RSTART - 1)
    ent = substr(rest, RSTART + 1, RLENGTH - 2)
    if (ent == "lt") out = out "<"
    else if (ent == "gt") out = out ">"
    else if (ent == "quot") out = out "\""
    else if (ent == "apos") out = out "'"
    else if (ent == "nbsp") out = out " "
    else if (ent == "amp") out = out "&"
    else {
      if (substr(ent, 1, 2) == "#x") code = strtonum("0" substr(ent, 2))
      else code = substr(ent, 2) + 0
      if (code == 160) out = out " "
      else if (code >= 32 && code <= 126) out = out sprintf("%c", code)
      else out = out " "
    }
    rest = substr(rest, RSTART + RLENGTH)
  }
  return out rest
}
BEGIN { RS = "<"; ORS = ""; skip = ""; incomment = 0 }
{
  seg = $0
  lseg = tolower(seg)
  if (incomment) {
    if (match(seg, /-->/)) {
      incomment = 0
      print decode_html(substr(seg, RSTART + 3))
    }
    next
  }
  if (lseg ~ /^!--/) {
    if (match(seg, /-->/)) {
      print decode_html(substr(seg, RSTART + 3))
    } else {
      incomment = 1
    }
    next
  }
  if (match(seg, />/)) {
    tag = substr(lseg, 1, RSTART - 1)
    rest = substr(seg, RSTART + 1)
  } else {
    tag = lseg
    rest = ""
  }
  if (skip != "") {
    if (tag ~ ("^/" skip "([ \t/>]|$)")) {
      skip = ""
    } else if (skip != "svg" && tag ~ /^(\/head|body|\/body|\/html)([ \t/>]|$)/) {
      skip = ""
      print "\n"
      if (rest != "") print decode_html(rest)
    }
    next
  }
  if (tag ~ /^(script|style|noscript|svg)([ \t/>]|$)/) {
    if (tag !~ /\/[ \t]*$/) {
      match(tag, /^(script|style|noscript|svg)/)
      skip = substr(tag, RSTART, RLENGTH)
    }
    next
  }
  if (tag ~ /^\/?(p|div|br|li|tr|h[1-6]|blockquote|section|article|header|footer|hr)([ \t/>]|$)/) {
    print "\n"
  }
  if (rest != "") print decode_html(rest)
}
AWK

  cat > "$LIB/df_all.awk" <<'AWK'
# Una sola pasada portable sobre todos los .flat pasados en ARGV.
# Emite: termino<TAB>df y al final escribe ndoc efectivo en ndoc_file.
BEGIN { ndoc = 0; prev_file = "" }
FILENAME != prev_file {
  prev_file = FILENAME
  ndoc++
  delete seen
}
{
  n = split($0, w, /[^a-z0-9]+/)
  for (i = 1; i <= n; i++) {
    t = w[i]
    if (length(t) >= 4 && t !~ /^[0-9]+$/ && !(t in seen)) {
      seen[t] = 1
      df[t]++
    }
  }
}
END {
  for (t in df) printf "%s\t%d\n", t, df[t]
  if (ndoc_file != "") {
    print ndoc > ndoc_file
    close(ndoc_file)
  }
}
AWK

  cat > "$LIB/score.awk" <<'AWK'
BEGIN {
  while ((getline l < dffile) > 0) {
    if (l == "") continue
    split(l, a, "\t")
    if (a[1] != "") df[a[1]] = a[2] + 0
  }
  close(dffile)
  if (ndoc <= 0) ndoc = 1
  buf = ""; fbuf = ""; start = 0; bhead = 0
  upmap["\303\201"]="A"; upmap["\303\200"]="A"; upmap["\303\204"]="A"; upmap["\303\202"]="A"
  upmap["\303\211"]="E"; upmap["\303\210"]="E"; upmap["\303\213"]="E"; upmap["\303\212"]="E"
  upmap["\303\215"]="I"; upmap["\303\214"]="I"; upmap["\303\217"]="I"; upmap["\303\216"]="I"
  upmap["\303\223"]="O"; upmap["\303\222"]="O"; upmap["\303\226"]="O"; upmap["\303\224"]="O"
  upmap["\303\232"]="U"; upmap["\303\231"]="U"; upmap["\303\234"]="U"; upmap["\303\233"]="U"
  upmap["\303\221"]="N"; upmap["\303\207"]="C"
}
function is_header(s,   up, k) {
  if (s ~ /^#{1,6}[ \t]/ || s ~ /^[0-9]+[.)][ \t]/) return 1
  up = s
  gsub(/^(\302\277|\302\241)+/, "", up)
  for (k in upmap) if (index(up, k) > 0) gsub(k, upmap[k], up)
  return (up ~ /^[A-Z][A-Z0-9 ,.:?!-]{8,}$/)
}
function idf(t) {
  return log((ndoc + 1) / (((t in df) ? df[t] : 0) + 1)) + 1
}
function emit(   nt, i, t, sum, rar, sc, tg, txt, flat, posb, pen, pos, w, uq,
              mdef, mcau, mpro, mcon, mmed, mnum, mest, mcit, boil) {
  if (buf == "") return
  txt = buf; flat = fbuf
  gsub(/[\t\r\n]+/, " ", txt);  gsub(/  +/, " ", txt);  sub(/^ +/, "", txt);  sub(/ +$/, "", txt)
  gsub(/[\t\r\n]+/, " ", flat); gsub(/  +/, " ", flat); sub(/^ +/, "", flat); sub(/ +$/, "", flat)
  if (txt == "") { buf = ""; fbuf = ""; return }

  split(flat, w, /[^a-z0-9]+/)
  nt = 0; sum = 0; delete uq
  for (i in w) {
    t = w[i]
    if (length(t) >= 3) {
      nt++
      if (length(t) >= 4 && t !~ /^[0-9]+$/ && !(t in uq)) {
        uq[t] = 1
        sum += idf(t)
      }
    }
  }
  if (nt < 1) { buf = ""; fbuf = ""; return }

  rar = (sum / sqrt(nt + 1)) / 4.0
  if (rar > 1.6) rar = 1.6

  mdef = (flat ~ /(^|[^a-z])(es|son|era|significa|consiste|se define|se entiende|se refiere|denominad[oa]|llamad[oa]|equivale|comprende|abarca)([^a-z]|$)/)
  mcau = (flat ~ /(^|[^a-z])(porque|por que|debido a|a causa|en consecuencia|por lo tanto|por ende|implica|genera|produce|provoca|deriva|ocasiona|resulta en)([^a-z]|$)/)
  mpro = (flat ~ /(^|[^a-z])(primero|segundo|tercero|cuarto|quinto|paso|etapa|fase|procedimiento|protocolo|hay que|se debe|debe|deben|realiza|aplica|ejecuta|inicia|repite|verifica|mide|registra|coloca|sostiene|respira|observa)([^a-z]|$)/)
  mcon = (flat ~ /(^|[^a-z])(si|siempre que|en caso|cuando|requiere|necesita|condicion|supuesto|asumiendo|previo|antes de)([^a-z]|$)/)
  mmed = (flat ~ /(^|[^a-z])(medicion|medir|porcentaje|unidad|escala|frecuencia|intensidad|duracion|magnitud|distancia|angulo|grados|hertz|milisegundo|segundo|minuto)([^a-z]|$)/)
  mnum = (flat ~ /[0-9]/)
  mest = bhead
  mcit = (index(txt, "\302\253") > 0 || index(txt, "\302\273") > 0 || flat ~ /\([a-z]+,[ ]*[0-9]{4}\)/)
  boil = (flat ~ /(indice|tabla de contenido|copyright|todos los derechos reservados)/ && nt < 40)

  pos = (total_lines > 0) ? (start / total_lines) : 0
  posb = (pos <= 0.12) ? 0.5 : ((pos >= 0.85) ? 0.2 : 0)

  pen = 0
  if (nt < 8) pen += 1.2
  if (nt > 320) pen += 0.5
  if (boil) pen += 2.5

  sc = 2.0 * rar + 1.9 * mdef + 1.7 * mcau + 1.5 * mpro + 1.1 * mcon \
     + 1.0 * mmed + 0.7 * mnum + 1.0 * mest + 0.35 * mcit + posb - pen

  tg = ""
  if (rar > 0.55) tg = tg "RARO,"
  if (mdef) tg = tg "DEF,"
  if (mcau) tg = tg "CAUSA,"
  if (mpro) tg = tg "PROC,"
  if (mcon) tg = tg "COND,"
  if (mmed) tg = tg "MED,"
  if (mnum) tg = tg "NUM,"
  if (mest) tg = tg "ESTRUCT,"
  if (mcit) tg = tg "CITA,"
  if (boil) tg = tg "BOILER,"
  sub(/,$/, "", tg)
  if (tg == "") tg = "NEUTRO"

  if (sc >= min_score)
    printf "%d\t%.4f\t%s\t%s\n", start, sc, tg, substr(txt, 1, maxchars)

  buf = ""; fbuf = ""
}
{
  r = (getline fl < flatfile)
  if (r <= 0) fl = ""
  isblank = ($0 ~ /^[ \t]*$/)
  fblank  = (fl ~ /^[ \t]*$/)

  if (isblank && (fblank || fl == "")) {
    if (buf != "") emit()
    next
  }
  if (buf == "") {
    start = FNR
    bhead = is_header($0)
  }
  buf  = (buf  == "" ? $0 : buf  "\n" $0)
  fbuf = (fbuf == "" ? fl : fbuf "\n" fl)
}
END {
  if (buf != "") emit()
  close(flatfile)
}
AWK

  cat > "$LIB/dedup.awk" <<'AWK'
# Deduplicacion por clave canonica completa + Jaccard de tokens (>=3 chars).
function tokenize(s, out_arr,   w, n, i, t, c) {
  delete out_arr
  n = split(tolower(s), w, /[^a-z0-9]+/)
  c = 0
  for (i = 1; i <= n; i++) {
    t = w[i]
    if (length(t) >= 3 && !(t in out_arr)) {
      out_arr[t] = 1
      c++
    }
  }
  return c
}
BEGIN { nkept = 0 }
NR > 1 && FNR == 1 {
  nkept = 0
  delete exact
  delete toklen
  delete tokset
}
{
  split($0, f, "\t")
  if (length(f) < 4) next
  sig = tolower(f[4])
  gsub(/[^a-z0-9]/, "", sig)
  key = sig
  if (key in exact) next

  nt = tokenize(f[4], cur)
  dup = 0
  for (k = 1; k <= nkept; k++) {
    inter = 0
    for (t in cur) {
      if ((k SUBSEP t) in tokset) inter++
    }
    uni = nt + toklen[k] - inter
    if (uni > 0 && (inter / uni) >= jthresh) {
      dup = 1
      break
    }
  }
  if (dup) next

  exact[key] = 1
  nkept++
  toklen[nkept] = nt
  for (t in cur) tokset[nkept SUBSEP t] = 1
  print
  if (nkept >= maxkeep) exit
}
AWK

  cat > "$LIB/bridge.awk" <<'AWK'
{
  if (ndoc <= 0) next
  t = $1; f = $2 + 0
  if (length(t) >= 7 && f >= 2 && f <= ndoc * 0.6) {
    id = log((ndoc + 1) / (f + 1))
    if (id >= 1.2) printf "%.4f\t%d\t%s\n", id, f, t
  }
}
AWK

  cat > "$LIB/report_doc.awk" <<'AWK'
# Genera un reporte Markdown completo en una sola pasada por documento.
function first_sentence(s,   p) {
  p = index(s, ". ")
  if (p > 0) s = substr(s, 1, p - 1)
  if (length(s) > 240) s = substr(s, 1, 240)
  return s
}
function has_tag(tags, t) {
  return (tags ~ ("(^|,)" t "(,|$)"))
}
BEGIN {
  FS = "\t"
  n_all = 0; n_tsv = 0; n_srt = 0
  nproc = 0; ncond = 0; nmed = 0; ncau = 0; top = "0"

  while ((getline l < allfile) > 0) {
    if (l == "") continue
    split(l, a, "\t")
    n_all++
    all_ln[n_all] = a[1]; all_sc[n_all] = a[2]; all_tg[n_all] = a[3]; all_tx[n_all] = a[4]
    if (has_tag(a[3], "PROC"))  nproc++
    if (has_tag(a[3], "COND"))  ncond++
    if (has_tag(a[3], "MED"))   nmed++
    if (has_tag(a[3], "CAUSA")) ncau++
  }
  close(allfile)

  while ((getline l < tsvfile) > 0) {
    if (l == "") continue
    split(l, a, "\t")
    n_tsv++
    if (n_tsv == 1) top = a[2]
    tsv_ln[n_tsv] = a[1]; tsv_sc[n_tsv] = a[2]; tsv_tg[n_tsv] = a[3]; tsv_tx[n_tsv] = a[4]
  }
  close(tsvfile)

  while ((getline l < srtfile) > 0) {
    if (l == "") continue
    split(l, a, "\t")
    n_srt++
    srt_ln[n_srt] = a[1]; srt_sc[n_srt] = a[2]; srt_tg[n_srt] = a[3]; srt_tx[n_srt] = a[4]
  }
  close(srtfile)

  printf "# %s\n\n", rel
  printf "- Unidades analizadas: %d\n", n_all
  printf "- Bytes: %s · SHA256: `%s`\n", sz, h
  printf "- Score maximo: %s · PROC=%d COND=%d MED=%d CAUSA=%d\n\n", top, nproc, ncond, nmed, ncau

  printf "## 1. Sintesis extractiva\n\n"
  if (n_tsv > 0) {
    lim = (n_tsv < 5) ? n_tsv : 5
    for (i = 1; i <= lim; i++) printf "- (L%s) %s\n", tsv_ln[i], first_sentence(tsv_tx[i])
  } else {
    print "Sin unidades puntuables: el archivo no aporta prosa analizable."
  }
  print ""

  printf "## 2. Nucleos rankeados\n\n"
  if (n_tsv > 0) {
    for (i = 1; i <= n_tsv; i++)
      printf "### 2.%d [L%s] score %s · %s\n\n> %s\n\n", i, tsv_ln[i], tsv_sc[i], tsv_tg[i], tsv_tx[i]
  } else {
    print "Sin nucleos: cero unidades superaron el filtro.\n"
  }

  printf "## 3. Puntos ciegos (alta rareza, baja senal superficial)\n\n"
  blind = 0
  for (i = 1; i <= n_srt; i++) {
    if (has_tag(srt_tg[i], "RARO") && !has_tag(srt_tg[i], "ESTRUCT") && !has_tag(srt_tg[i], "NUM")) {
      blind++
      printf "- (L%s) score %s · %s — %s\n", srt_ln[i], srt_sc[i], srt_tg[i], first_sentence(srt_tx[i])
      if (blind >= 5) break
    }
  }
  if (blind == 0) print "No se detectaron unidades de alta rareza fuera de estructura."
  print ""

  printf "## 4. Protocolo de replica\n\n"
  if (nproc >= 2) {
    print "Pasos presentes en el material, en orden de aparicion:\n"
    step = 0
    for (i = 1; i <= n_all; i++) {
      if (has_tag(all_tg[i], "PROC")) {
        step++
        printf "%d. [L%s] %s\n", step, all_ln[i], all_tx[i]
      }
    }
    print ""
  } else {
    printf "El material no contiene una secuencia procedimental suficiente (unidades PROC=%d). No se sintetizan pasos ausentes.\n\n", nproc
  }

  printf "### 4.1 Precondiciones\n\n"
  c = 0
  for (i = 1; i <= n_all && c < 8; i++) {
    if (has_tag(all_tg[i], "COND")) { c++; printf "- [L%s] %s\n", all_ln[i], all_tx[i] }
  }
  if (c == 0) print "Sin condiciones explicitas en el texto."
  print ""

  printf "### 4.2 Comprobaciones\n\n"
  c = 0
  for (i = 1; i <= n_all && c < 8; i++) {
    if (has_tag(all_tg[i], "MED")) { c++; printf "- [L%s] %s\n", all_ln[i], all_tx[i] }
  }
  if (c == 0) print "Sin magnitudes ni criterios de verificacion declarados."
  print ""

  printf "### 4.3 Por que ocurre\n\n"
  c = 0
  for (i = 1; i <= n_srt && c < 8; i++) {
    if (has_tag(srt_tg[i], "CAUSA")) { c++; printf "- [L%s] %s\n", srt_ln[i], srt_tx[i] }
  }
  if (c == 0) print "El texto no expone relaciones causales explicitas."
  print ""

  printf "## 5. Vacios declarados\n\n"
  vac = 0
  if (nproc < 2) { print "- Sin secuencia replicable completa."; vac++ }
  if (ncau == 0) { print "- Sin mecanismo causal declarado."; vac++ }
  if (nmed == 0) { print "- Sin criterios de medicion."; vac++ }
  if (ncond == 0){ print "- Sin precondiciones."; vac++ }
  if (n_all < 3) { printf "- Material insuficiente (%d unidades).\n", n_all; vac++ }
  if (vac == 0)  print "- Ningun vacio critico detectado por marcadores."
  print ""
}
AWK

  cat > "$LIB/rss.awk" <<'AWK'
BEGIN {
  root = rootpid + 0
  if (pgkib <= 0) pgkib = 4
  cmd = "ls /proc"
  while ((cmd | getline p) > 0) {
    if (p !~ /^[0-9]+$/) continue
    f = "/proc/" p "/stat"
    if ((getline line < f) > 0) {
      close(f)
      i = 0
      for (j = length(line); j >= 1; j--) if (substr(line, j, 1) == ")") { i = j; break }
      if (i > 0) {
        split(substr(line, i + 2), g, " ")
        par[p] = g[2] + 0
      }
    } else close(f)
  }
  close(cmd)
  total = 0
  for (q in par) {
    x = q; d = 0
    while (x != 0 && d < 16 && (x in par) && x != root) { x = par[x]; d++ }
    if (x == root || q == root) {
      m = "/proc/" q "/statm"
      if ((getline ml < m) > 0) {
        split(ml, mm, " ")
        total += mm[2] * pgkib
      }
      close(m)
    }
  }
  printf "%d\n", total
}
AWK
}

# ------------------------- SCAN -------------------------
cmd_scan() {
  check_tmp_space
  local old_map="$TMP/map.prev"
  if (( INCREMENTAL == 1 )) && [[ -s $MAP ]]; then cp -f "$MAP" "$old_map"; else : > "$old_map"; fi

  : > "$TMP/skipped.tsv"
  local raw="$TMP/map.raw"
  : > "$raw"
  local f rel sz h n=0 badchar=0

  while IFS= read -r -d '' f; do
    rel=${f#"$ROOT"/}
    case $rel in .apex|.apex/*) continue ;; esac
    if [[ $rel == *$'\t'* || $rel == *$'\n'* || $rel == *$'\r'* ]]; then
      printf '%s\t%s\n' "${rel//[$'\t\r\n']/_}" "nombre_con_delimitador" >> "$TMP/skipped.tsv"
      badchar=$(( badchar + 1 ))
      continue
    fi
    is_safe_rel "$rel" || continue
    [[ -f $f && ! -L $f ]] || continue
    in_root "$f" || continue
    sz=$(stat -c %s -- "$f") || continue
    if (( sz <= 0 )); then
      printf '%s\t%s\n' "$rel" "vacio" >> "$TMP/skipped.tsv"
      continue
    fi
    if (( sz > MAX_FILE_BYTES )); then
      printf '%s\t%s\t%s\n' "$rel" "excede_limite" "$sz" >> "$TMP/skipped.tsv"
      continue
    fi
    h=$(sha256sum -- "$f"); h=${h%% *}; h=${h#\\}
    printf '%s\t%s\t%s\n' "$rel" "$sz" "$h" >> "$raw"
  done < <(find "$ROOT" -path "$ROOT/.apex" -prune -o -type f \
             \( -iname '*.md' -o -iname '*.markdown' -o -iname '*.txt' -o -iname '*.text' \
             -o -iname '*.docx' -o -iname '*.pdf' -o -iname '*.html' -o -iname '*.htm' \
             -o -iname '*.org' -o -iname '*.rst' \) -print0)

  local stage="$TMP/.stage.map.$$"
  : > "$stage"
  while IFS=$'\t' read -r rel sz h; do
    n=$(( n + 1 ))
    printf '%d\t%s\t%s\t%s\t%s\n' "$n" "$rel" "$sz" "$h" "$TEXT/$n.txt" >> "$stage"
  done < <(LC_ALL=C sort -t$'\t' -k1,1 -S 4M -T "$TMP" -- "$raw")
  mv -f -- "$stage" "$MAP"
  NDOC=$n
  rm -f -- "$raw"
  note "scan: $NDOC documentos, $(wc -l < "$TMP/skipped.tsv") omitidos (delimitadores=${badchar})"
}

# ------------------------- EXTRACT -------------------------
check_docx_size() {
  local src=$1 sz
  sz=$(timeout "$CMD_TIMEOUT" unzip -l -- "$src" word/document.xml 2>/dev/null | gawk '
    $1 ~ /^[0-9]+$/ && $NF == "word/document.xml" { print $1; exit }
  ')
  [[ -n $sz && $sz =~ ^[0-9]+$ ]] || return 1
  (( sz > 0 && sz <= MAX_DOCX_XML_BYTES )) || return 3
  return 0
}

convert_to_text() {
  local src=$1 dst=$2 ext=${1##*.}
  ext=${ext,,}
  local t="$TMP/.conv.$$"
  local rc=0
  case $ext in
    md|markdown|txt|text|org|rst)
      cp -- "$src" "$t" ;;
    docx)
      check_docx_size "$src" || return $?
      timeout "$CMD_TIMEOUT" unzip -p -- "$src" word/document.xml > "$t.x" 2>/dev/null \
        || { rm -f -- "$t.x"; return 1; }
      gawk -f "$LIB/docx.awk" "$t.x" > "$t" || { rm -f -- "$t.x" "$t"; return 1; }
      rm -f -- "$t.x" ;;
    html|htm)
      timeout "$CMD_TIMEOUT" gawk -f "$LIB/html.awk" "$src" > "$t" || { rm -f -- "$t"; return 1; } ;;
    pdf)
      command -v pdftotext >/dev/null 2>&1 || return 2
      timeout "$CMD_TIMEOUT" pdftotext -q -layout -- "$src" "$t" 2>/dev/null \
        || { rm -f -- "$t"; return 1; } ;;
    *) return 1 ;;
  esac
  [[ -s $t ]] || { rm -f -- "$t"; return 1; }
  mv -f -- "$t" "$dst"
  return $rc
}

link_or_copy() {
  local src=$1 dst=$2
  ln -f -- "$src" "$dst" 2>/dev/null || cp -f -- "$src" "$dst"
}

prune_cache() {
  local cf base h ref="$TMP/valid_hashes.txt"
  [[ -f $ref ]] || return 0
  for cf in "$CACHE"/*.txt "$CACHE"/*.flat; do
    [[ -e $cf ]] || continue
    base=${cf##*/}
    h=${base%.*}
    if ! gawk -v h="$h" '$0==h { f=1; exit } END { exit !f }' "$ref" 2>/dev/null; then
      rm -f -- "$cf"
    fi
  done
}

cmd_extract() {
  [[ -f $MAP ]] || die "ejecuta primero: scan"
  local idx rel sz h tpath real_tpath rc=0 reused=0
  gawk -F'\t' 'NF != 5 { bad=1; exit } END { exit bad }' "$MAP" \
    || die "map.tsv corrupto (filas con != 5 columnas)"
  local stage_ext="$TMP/.stage.extract.$$"
  local valid_h="$TMP/valid_hashes.txt"
  local text_canon
  text_canon=$(realpath -m -- "$TEXT") || die "TEXT no canonicalizable"
  rm -f -- "$TEXT"/*.txt "$TEXT"/*.flat
  : > "$stage_ext"
  : > "$valid_h"

  while IFS=$'\t' read -r idx rel sz h tpath; do
    is_uint "$idx" || die "map.tsv corrupto (idx invalido)"
    is_safe_rel "$rel" || die "map.tsv corrupto (rel inseguro: $rel)"
    [[ $h =~ ^[0-9a-f]{64}$ ]] || die "map.tsv corrupto (hash invalido para $rel)"
    real_tpath=$(realpath -m -- "$tpath" 2>/dev/null) || die "tpath no canonicalizable"
    [[ $real_tpath == "$text_canon/$idx.txt" ]] || die "tpath fuera de $TEXT: $tpath"
    [[ -f $ROOT/$rel && ! -L $ROOT/$rel ]] || {
      printf '%s\t%s\n' "$rel" "ausente_o_symlink" >> "$TMP/skipped.tsv"
      continue
    }

    if (( INCREMENTAL == 1 )) && [[ -s $CACHE/$h.txt && -s $CACHE/$h.flat ]]; then
      link_or_copy "$CACHE/$h.txt" "$tpath"
      link_or_copy "$CACHE/$h.flat" "$TEXT/$idx.flat"
      printf '%s\t%s\n' "$idx" "$rel" >> "$stage_ext"
      printf '%s\n' "$h" >> "$valid_h"
      reused=$(( reused + 1 ))
      continue
    fi
    rc=0
    convert_to_text "$ROOT/$rel" "$tpath" || rc=$?
    if (( rc != 0 )); then
      case $rc in
        2) printf '%s\t%s\n' "$rel" "pdf_sin_pdftotext" >> "$TMP/skipped.tsv" ;;
        3) printf '%s\t%s\n' "$rel" "docx_xml_excede_limite" >> "$TMP/skipped.tsv" ;;
        *) printf '%s\t%s\n' "$rel" "no_convertible" >> "$TMP/skipped.tsv" ;;
      esac
      rm -f -- "$tpath" "$TEXT/$idx.flat"
      continue
    fi
    gawk -f "$LIB/norm.awk" "$tpath" > "$TMP/.norm.$$"
    mv -f -- "$TMP/.norm.$$" "$tpath"
    gawk -f "$LIB/flat.awk" "$tpath" > "$TMP/.norm.$$"
    mv -f -- "$TMP/.norm.$$" "$TEXT/$idx.flat"
    if (( INCREMENTAL == 1 )); then
      link_or_copy "$tpath" "$CACHE/$h.txt"
      link_or_copy "$TEXT/$idx.flat" "$CACHE/$h.flat"
    fi
    printf '%s\t%s\n' "$idx" "$rel" >> "$stage_ext"
    printf '%s\n' "$h" >> "$valid_h"
  done < "$MAP"

  mv -f -- "$stage_ext" "$TMP/extract.tsv"
  (( INCREMENTAL == 1 )) && prune_cache
  note "extract: $(wc -l < "$TMP/extract.tsv") textos normalizados (reutilizados=${reused})"
}

# ------------------------- RANK -------------------------
df_pass() {
  local -a flats=()
  local idx rel
  while IFS=$'\t' read -r idx rel; do
    [[ -s $TEXT/$idx.flat ]] && flats+=("$TEXT/$idx.flat")
  done < "$TMP/extract.tsv"

  if (( ${#flats[@]} == 0 )); then
    : > "$TMP/df.tsv"
    NDOC_EFF=0
    printf '0\n' > "$TMP/ndoc_eff.txt"
    note "rank: 0 documentos con texto"
    return 0
  fi

  check_tmp_space
  local stage_df="$TMP/.stage.df.$$"
  local ndoc_f="$TMP/ndoc_eff.txt"
  gawk -v ndoc_file="$ndoc_f" -f "$LIB/df_all.awk" "${flats[@]}" \
    | LC_ALL=C sort -t$'\t' -k1,1 -S 4M -T "$TMP" > "$stage_df"
  mv -f -- "$stage_df" "$TMP/df.tsv"
  NDOC_EFF=$(cat -- "$ndoc_f" 2>/dev/null || echo "${#flats[@]}")
  is_uint "$NDOC_EFF" || NDOC_EFF=${#flats[@]}
  note "rank: vocabulario $(wc -l < "$TMP/df.tsv") terminos, ndoc_eff=${NDOC_EFF}"
}

score_doc() {
  local idx=$1 tpath=$2 flat="$TEXT/$1.flat"
  [[ -s $tpath && -s $flat ]] || return 0
  local total
  total=$(gawk 'END { print NR }' "$tpath")
  gawk -v dffile="$TMP/df.tsv" -v ndoc="$NDOC_EFF" -v total_lines="$total" \
       -v flatfile="$flat" -v maxchars="$MAX_UNIT_CHARS" -v min_score="$MIN_SCORE" \
       -f "$LIB/score.awk" -- "$tpath" > "$UNITS/$idx.raw"
  LC_ALL=C sort -t$'\t' -k2,2gr -k1,1n -S 4M -T "$TMP" -- "$UNITS/$idx.raw" > "$UNITS/$idx.sorted"
  LC_ALL=C sort -t$'\t' -k1,1n -S 4M -T "$TMP" -- "$UNITS/$idx.raw" > "$UNITS/$idx.all"
  gawk -v maxkeep="$TOPN" -v jthresh="$DEDUP_JACCARD" -f "$LIB/dedup.awk" "$UNITS/$idx.sorted" > "$UNITS/$idx.tsv"
  rm -f -- "$UNITS/$idx.raw"
}

cmd_rank() {
  [[ -f $TMP/extract.tsv ]] || die "ejecuta primero: extract"
  rm -f -- "$UNITS"/*.tsv "$UNITS"/*.sorted "$UNITS"/*.all "$UNITS"/*.raw
  df_pass
  if (( NDOC_EFF <= 0 )); then
    note "rank: 0 documentos efectivos, omitiendo scoring"
    return 0
  fi
  local idx rel
  while IFS=$'\t' read -r idx rel; do
    score_doc "$idx" "$TEXT/$idx.txt"
  done < "$TMP/extract.tsv"
  note "rank: artefactos en $UNITS ($(find "$UNITS" -maxdepth 1 -type f | wc -l))"
}

# ------------------------- REPORT -------------------------
safe_name() {
  local raw=$1 s h
  s=${raw//\//__}
  s=${s//[^A-Za-z0-9._-]/_}
  h=$(printf '%s' "$raw" | sha256sum)
  h=${h%% *}
  printf '%s_%s' "${s:0:51}" "${h:0:8}"
}

first_sentence() {
  local s=$1
  s=${s%%. *}
  (( ${#s} > 240 )) && s=${s:0:240}
  printf '%s' "$s"
}

cmd_report() {
  [[ -f $MAP ]] || die "ejecuta primero: scan/extract/rank"
  check_tmp_space
  NDOC_EFF=$(cat -- "$TMP/ndoc_eff.txt" 2>/dev/null || wc -l < "$TMP/extract.tsv" 2>/dev/null || echo 0)
  is_uint "$NDOC_EFF" || NDOC_EFF=0
  rm -f -- "$OUT"/*.md "$OUT/evidencia.jsonl" "$OUT/global_nucleos.tsv" "$OUT/bridge.tsv"

  local idx rel sz h out_md stage_md
  while IFS=$'\t' read -r idx rel sz h _; do
    [[ -s $UNITS/$idx.all ]] || continue
    out_md="$OUT/$(printf '%03d' "$idx")_$(safe_name "$rel").md"
    stage_md="$TMP/.stage.md.$$"
    gawk -v rel="$rel" -v sz="$sz" -v h="$h" \
         -v allfile="$UNITS/$idx.all" -v tsvfile="$UNITS/$idx.tsv" -v srtfile="$UNITS/$idx.sorted" \
         -f "$LIB/report_doc.awk" > "$stage_md"
    mv -f -- "$stage_md" "$out_md"
  done < "$MAP"

  local ev="$TMP/ev.tsv"
  : > "$ev"
  while IFS=$'\t' read -r idx rel sz h _; do
    [[ -s $UNITS/$idx.tsv ]] || continue
    gawk -v d="$rel" '{ print d "\t" $0 }' "$UNITS/$idx.tsv" >> "$ev"
  done < "$MAP"

  local stage_ev="$TMP/.stage.ev.$$"
  if [[ -s $ev ]]; then
    jq -R -c 'split("\t") | {archivo:.[0], linea:(.[1]|tonumber), score:(.[2]|tonumber), tags:(.[3]|split(",")), texto:.[4]}' \
      < "$ev" > "$stage_ev" || die "fallo al construir evidencia.jsonl"
    LC_ALL=C sort -t$'\t' -k3,3gr -S 4M -T "$TMP" -- "$ev" > "$OUT/global_nucleos.tsv"
  else
    : > "$stage_ev"
    : > "$OUT/global_nucleos.tsv"
  fi
  mv -f -- "$stage_ev" "$OUT/evidencia.jsonl"

  if [[ -s $TMP/df.tsv && $NDOC_EFF -gt 0 ]]; then
    gawk -v ndoc="$NDOC_EFF" -f "$LIB/bridge.awk" "$TMP/df.tsv" \
      | LC_ALL=C sort -gr -S 4M -T "$TMP" | head -n 25 > "$OUT/bridge.tsv" || true
  else
    : > "$OUT/bridge.tsv"
  fi

  local idxf="$OUT/_APEX_INDICE.md"
  local stage_idx="$TMP/.stage.idx.$$"
  {
    printf '# APEX · Indice del corpus (v2.2.1)\n\n'
    printf -- '- Raiz: `%s`\n- Documentos escaneados: %s\n- Documentos efectivos (con texto): %s\n- Generado: %s\n\n' \
      "$ROOT" "$NDOC" "$NDOC_EFF" "$(date -Iseconds)"
    printf '## Documentos\n\n| # | Documento | Bytes | Unidades | Score max | Reporte |\n|---|---|---|---|---|---|\n'
    while IFS=$'\t' read -r idx rel sz h _; do
      local u=0 s=0
      [[ -s $UNITS/$idx.all ]] && u=$(wc -l < "$UNITS/$idx.all")
      [[ -s $UNITS/$idx.tsv ]] && s=$(head -n1 -- "$UNITS/$idx.tsv" | cut -f2)
      local repfile
      repfile="$(printf '%03d' "$idx")_$(safe_name "$rel").md"
      printf '| %s | `%s` | %s | %s | %s | [%s](%s) |\n' \
        "$idx" "$rel" "$sz" "$u" "${s:-0}" "$(safe_name "$rel")" "$repfile"
    done < "$MAP"
    printf '\n## Nucleos globales (top 20)\n\n'
    if [[ -s $OUT/global_nucleos.tsv ]]; then
      head -n 20 -- "$OUT/global_nucleos.tsv" | while IFS=$'\t' read -r d l s t x; do
        printf -- '- `%s` L%s · %s · %s — %s\n' "$d" "$l" "$s" "$t" "$(first_sentence "$x")"
      done
    else
      printf 'Sin nucleos globales.\n'
    fi
    printf '\n## Conceptos puente (df>=2, idf>=1.2)\n\n'
    if [[ -s $OUT/bridge.tsv ]]; then
      while IFS=$'\t' read -r id f tk; do
        printf -- '- `%s` (idf %s, %s documentos)\n' "$tk" "$id" "$f"
      done < "$OUT/bridge.tsv"
    else
      printf 'Ningun termino cumple el criterio.\n'
    fi
    printf '\n## Omitidos\n\n'
    if [[ -s $TMP/skipped.tsv ]]; then
      while IFS=$'\t' read -r a b c; do
        printf -- '- `%s` — %s %s\n' "$a" "$b" "${c:-}"
      done < "$TMP/skipped.tsv"
    else
      printf 'Ninguno.\n'
    fi
    printf '\nFormula: `2.0·rarity + 1.9·DEF + 1.7·CAUSA + 1.5·PROC + 1.1·COND + 1.0·MED + 0.7·NUM + 1.0·ESTRUCT + 0.35·CITA + bonus_pos - penalizacion`.\n'
  } > "$stage_idx"
  mv -f -- "$stage_idx" "$idxf"

  note "report: indice en $idxf"
}

# ------------------------- VERIFY -------------------------
cmd_verify() {
  local fail=0 idx rel sz h tpath
  [[ -f $MAP ]] || { printf 'FALLO: map.tsv ausente\n'; return 1; }
  if ! gawk -F'\t' 'NF != 5 { bad=1; exit } END { exit bad }' "$MAP"; then
    printf 'FALLO: map.tsv corrupto (filas con != 5 columnas)\n'; fail=1
  fi
  [[ -f $OUT/evidencia.jsonl ]] || { printf 'FALLO: evidencia.jsonl ausente\n'; fail=1; }

  local ndocs=0 ntext=0 expected_ev=0 actual_ev=0
  while IFS=$'\t' read -r idx rel sz h tpath; do
    ndocs=$(( ndocs + 1 ))
    if ! is_safe_rel "$rel"; then
      printf 'FALLO: ruta insegura en map.tsv: %s\n' "$rel"; fail=1; continue
    fi
    [[ -s $tpath ]] && ntext=$(( ntext + 1 ))
    [[ -s $UNITS/$idx.tsv ]] && expected_ev=$(( expected_ev + $(wc -l < "$UNITS/$idx.tsv") ))
    if [[ -L $ROOT/$rel ]] || ! in_root "$ROOT/$rel"; then
      printf 'FALLO: archivo es symlink o escapa de ROOT: %s\n' "$rel"; fail=1; continue
    fi
    local real
    real=$(sha256sum -- "$ROOT/$rel" 2>/dev/null || true); real=${real%% *}; real=${real#\\}
    if [[ $real != "$h" ]]; then
      printf 'FALLO: huella cambiada o archivo ausente: %s\n' "$rel"; fail=1
    fi
  done < "$MAP"

  [[ -f $OUT/evidencia.jsonl ]] && actual_ev=$(wc -l < "$OUT/evidencia.jsonl")
  if (( expected_ev > 0 )) && [[ ! -s $OUT/evidencia.jsonl ]]; then
    printf 'FALLO: evidencia.jsonl vacio pero esperado=%d\n' "$expected_ev"; fail=1
  fi
  if (( expected_ev != actual_ev )); then
    printf 'FALLO: conteo evidencia.jsonl (%d) != unidades *.tsv (%d)\n' "$actual_ev" "$expected_ev"; fail=1
  fi

  if [[ -s $OUT/evidencia.jsonl ]]; then
    if ! jq -e -c 'has("archivo") and has("linea") and has("score") and has("tags") and has("texto") and (.archivo|type=="string") and ((.archivo|startswith("/")|not)) and ((.archivo|contains("..")|not))' \
      "$OUT/evidencia.jsonl" >/dev/null 2>&1; then
      printf 'FALLO: evidencia.jsonl contiene JSON, esquema o ruta invalida\n'; fail=1
    else
      local bad_refs
      bad_refs=$(jq -r '.archivo' "$OUT/evidencia.jsonl" | gawk -F'\t' '
        NR==FNR { valid[$2]=1; next }
        !($0 in valid) { print; exit 1 }
      ' "$MAP" - 2>/dev/null || true)
      if [[ -n $bad_refs ]]; then
        printf 'FALLO: evidencia.jsonl referencia archivo fuera de map.tsv: %s\n' "$bad_refs"; fail=1
      fi
    fi
  fi

  [[ -s $OUT/_APEX_INDICE.md ]] || { printf 'FALLO: _APEX_INDICE.md ausente\n'; fail=1; }
  printf 'documentos=%d textos=%d evidencia=%d esperado=%d\n' "$ndocs" "$ntext" "$actual_ev" "$expected_ev"
  (( ntext < ndocs )) && printf 'AVISO: %d documentos sin texto convertido (ver .apex/tmp/skipped.tsv)\n' "$(( ndocs - ntext ))"

  if (( fail == 0 )); then
    printf 'VERIFY: OK\n'
  else
    printf 'VERIFY: con fallos\n'
    return 1
  fi
}

# ------------------------- BENCH -------------------------
cmd_bench() {
  local best=0 cur pid rc=0 t0 t1 pgkib
  pgkib=$(($(getconf PAGESIZE 2>/dev/null || echo 4096) / 1024))
  t0=$(date +%s)
  local -a args=(run --root "$ROOT" --top "$TOPN")
  (( INCREMENTAL == 1 )) && args+=(--incremental)
  bash "$SELFPATH" "${args[@]}" >/dev/null 2>&1 &
  pid=$!
  while kill -0 "$pid" 2>/dev/null; do
    cur=$(gawk -v rootpid="$pid" -v pgkib="$pgkib" -f "$LIB/rss.awk" 2>/dev/null || echo 0)
    (( cur > best )) && best=$cur
    sleep 0.2 2>/dev/null || sleep 1
  done
  wait "$pid" || rc=$?
  t1=$(date +%s)
  printf 'bench: rc=%d tiempo=%ds RSS_pico=%d KiB (muestreo 200 ms)\n' "$rc" "$(( t1 - t0 ))" "$best"
  return "$rc"
}

# ------------------------- LLM OPCIONAL (ANTI-SSRF + ANTI-DOS) -------------------------
is_private_ip() {
  local ip=${1#[}; ip=${ip%]}
  ip=${ip%%%*}
  if [[ $ip =~ ^::[fF]{4}:([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
    ip=${BASH_REMATCH[1]}
  elif [[ $ip =~ ^::[fF]{4}:([0-9a-fA-F]{1,4}):([0-9a-fA-F]{1,4})$ ]]; then
    local hi=$(( 16#${BASH_REMATCH[1]} )) lo=$(( 16#${BASH_REMATCH[2]} ))
    ip="$(( (hi >> 8) & 255 )).$(( hi & 255 )).$(( (lo >> 8) & 255 )).$(( lo & 255 ))"
  elif [[ $ip =~ ^0{1,4}:0{1,4}:0{1,4}:0{1,4}:0{1,4}:[fF]{4}:([0-9a-fA-F]{1,4}):([0-9a-fA-F]{1,4})$ ]]; then
    local hi=$(( 16#${BASH_REMATCH[1]} )) lo=$(( 16#${BASH_REMATCH[2]} ))
    ip="$(( (hi >> 8) & 255 )).$(( hi & 255 )).$(( (lo >> 8) & 255 )).$(( lo & 255 ))"
  elif [[ $ip =~ ^0{1,4}:0{1,4}:0{1,4}:0{1,4}:0{1,4}:[fF]{4}:([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
    ip=${BASH_REMATCH[1]}
  fi
  if [[ $ip =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
    local o1=${BASH_REMATCH[1]} o2=${BASH_REMATCH[2]}
    (( o1 == 0 || o1 == 10 || o1 == 127 )) && return 0
    (( o1 == 169 && o2 == 254 )) && return 0
    (( o1 == 172 && o2 >= 16 && o2 <= 31 )) && return 0
    (( o1 == 192 && o2 == 168 )) && return 0
    (( o1 == 100 && o2 >= 64 && o2 <= 127 )) && return 0
    (( o1 >= 224 )) && return 0
    return 1
  fi
  local lip=${ip,,}
  [[ $lip == "::1" || $lip == "::" || $lip == fe80:* || $lip == fc* || $lip == fd* || $lip == ff* ]] && return 0
  return 1
}

resolve_host_ips() {
  local h=$1
  if command -v getent >/dev/null 2>&1; then
    getent ahosts "$h" 2>/dev/null | gawk '{ print $1 }' | sort -u
  elif command -v drill >/dev/null 2>&1; then
    { drill -Q "$h" A 2>/dev/null; drill -Q "$h" AAAA 2>/dev/null; } | grep -E '^[0-9a-fA-F:.]+$' | sort -u
  elif command -v dig >/dev/null 2>&1; then
    { dig +short "$h" A 2>/dev/null; dig +short "$h" AAAA 2>/dev/null; } | grep -E '^[0-9a-fA-F:.]+$' | sort -u
  fi
}

cmd_llm() {
  need curl
  : "${APEX_LLM_URL:?definir APEX_LLM_URL}"
  [[ -s $OUT/evidencia.jsonl ]] || die "evidencia.jsonl ausente; ejecuta run primero"

  local llm_key=""
  if [[ -n ${APEX_LLM_KEY_FILE:-} ]]; then
    [[ -f $APEX_LLM_KEY_FILE && ! -L $APEX_LLM_KEY_FILE ]] || die "APEX_LLM_KEY_FILE invalido"
    local kperm
    kperm=$(stat -c %a -- "$APEX_LLM_KEY_FILE" 2>/dev/null || echo "")
    [[ $kperm =~ ^[0-7]+$ ]] && (( (8#$kperm & 077) == 0 )) \
      || die "APEX_LLM_KEY_FILE con permisos inseguros ($kperm); ejecuta: chmod 600 -- '$APEX_LLM_KEY_FILE'"
    IFS= read -r llm_key < "$APEX_LLM_KEY_FILE" || true
    llm_key=${llm_key%$'\r'}
  else
    llm_key=${APEX_LLM_KEY:-}
  fi
  [[ -n $llm_key ]] || die "definir APEX_LLM_KEY_FILE o APEX_LLM_KEY"
  [[ $llm_key != *$'\n'* && $llm_key != *$'\r'* ]] || die "credencial LLM contiene saltos de linea"

  [[ $APEX_LLM_URL != *[[:cntrl:][:space:]]* ]] || die "URL LLM contiene caracteres invalidos"
  local re='^(https?)://([^/@:]+|\[[^/@]+\])(:([0-9]+))?(/.*)?$'
  [[ $APEX_LLM_URL =~ $re ]] || die "URL LLM malformada o con userinfo"
  local scheme=${BASH_REMATCH[1]} host=${BASH_REMATCH[2]} port=${BASH_REMATCH[4]}
  local lhost=${host,,}
  [[ -n $port ]] || { [[ $scheme == "https" ]] && port=443 || port=80; }
  (( port >= 1 && port <= 65535 )) || die "puerto invalido en APEX_LLM_URL"

  local host_allowlisted=0
  if [[ -n ${APEX_LLM_ALLOW_HOSTS:-} ]]; then
    local allowed=0 ah
    local IFS_BAK=$IFS; IFS=','
    for ah in $APEX_LLM_ALLOW_HOSTS; do
      ah=${ah//[[:space:]]/}
      [[ -n $ah && ${ah,,} == "$lhost" ]] && allowed=1
    done
    IFS=$IFS_BAK
    (( allowed == 1 )) || die "host $host no esta en APEX_LLM_ALLOW_HOSTS"
    host_allowlisted=1
  fi

  local is_local=0
  if [[ $lhost == "localhost" || $lhost == "127.0.0.1" || $lhost == "[::1]" || $lhost == *.localhost || $lhost == *.local || $lhost == *.internal ]]; then
    is_local=1
  elif [[ $lhost =~ ^(0x[0-9a-f]+|[0-9]+|0[0-7]+(\.[0-9]+)*)$ ]]; then
    die "IP ofuscada no permitida en APEX_LLM_URL"
  elif is_private_ip "$lhost"; then
    is_local=1
  fi

  if [[ $scheme == "http" ]]; then
    [[ ${APEX_LLM_ALLOW_LOCAL:-0} == 1 && ( $lhost == "127.0.0.1" || $lhost == "localhost" || $lhost == "[::1]" || $host_allowlisted == 1 ) ]] \
      || die "http:// solo permitido para loopback (o host allowlisted) con APEX_LLM_ALLOW_LOCAL=1"
  elif (( is_local == 1 && host_allowlisted == 0 )); then
    [[ ${APEX_LLM_ALLOW_LOCAL:-0} == 1 && ( $lhost == "127.0.0.1" || $lhost == "localhost" || $lhost == "[::1]" ) ]] \
      || die "destino local/privado bloqueado (SSRF); requiere APEX_LLM_ALLOW_HOSTS explicito o APEX_LLM_ALLOW_LOCAL=1 con loopback"
  fi

  local -a curl_resolve=()
  if [[ ! $lhost =~ ^([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+|\[.*\])$ ]]; then
    local ips ip pinned=""
    ips=$(resolve_host_ips "$host" || true)
    if [[ -n $ips ]]; then
      while IFS= read -r ip; do
        [[ -n $ip ]] || continue
        if is_private_ip "$ip" && ! (( is_local == 1 && host_allowlisted == 1 )); then
          die "SSRF bloqueado: $host resuelve a IP privada/local ($ip)"
        fi
        [[ $ip == *%* ]] && continue
        [[ -z $pinned ]] && pinned=$ip
      done <<< "$ips"
      [[ -n $pinned ]] && curl_resolve=(--resolve "${host}:${port}:${pinned}")
    fi
  fi

  local model=${APEX_LLM_MODEL:-gpt-4o-mini}
  local payload="$TMP/llm.req.json" resp="$TMP/llm.resp.json" curlcfg="$TMP/.curl.$$"
  {
    printf 'Extrae nucleos, protocolo de replica y causalidad de la evidencia adjunta. '
    printf 'Cita siempre archivo y linea. No inventes nada fuera de la evidencia.\n\n'
    head -n 120 -- "$OUT/evidencia.jsonl"
  } > "$TMP/llm.context.txt"

  jq -n --arg m "$model" --rawfile c "$TMP/llm.context.txt" \
    '{model:$m, temperature:0.1, messages:[{role:"user", content:$c}]}' > "$payload"

  local esc_key=${llm_key//\\/\\\\}
  esc_key=${esc_key//\"/\\\"}
  printf 'header = "Authorization: Bearer %s"\n' "$esc_key" > "$curlcfg"
  chmod 600 -- "$curlcfg"

  local proto="=https"
  [[ $scheme == "http" ]] && proto="=http"

  local curl_rc=0 sz=0
  set +o pipefail
  curl -sS --proto "$proto" --max-redirs 0 --max-time 180 --max-filesize "$MAX_LLM_RESP_BYTES" \
       --retry 2 --retry-delay 2 --retry-connrefused \
       "${curl_resolve[@]}" \
       -K "$curlcfg" -H "Content-Type: application/json" \
       --data-binary @"$payload" -- "$APEX_LLM_URL" | head -c $(( MAX_LLM_RESP_BYTES + 1 )) > "$resp"
  curl_rc=${PIPESTATUS[0]}
  set -o pipefail
  rm -f -- "$curlcfg"

  sz=$(stat -c %s -- "$resp" 2>/dev/null || echo 0)
  if (( sz > MAX_LLM_RESP_BYTES )); then
    rm -f -- "$resp"
    die "respuesta LLM excede limite de ${MAX_LLM_RESP_BYTES} bytes (posible chunked DoS)"
  fi
  (( curl_rc == 0 )) || die "fallo de red en la sintesis LLM (rc=$curl_rc)"

  jq -e -r '.choices[0].message.content' -- "$resp" > "$OUT/sintesis_llm.md" \
    || die "respuesta LLM invalida"
  note "llm: $OUT/sintesis_llm.md"
}

# ------------------------- RUN -------------------------
cmd_run() {
  lock
  local t0 t1
  t0=$(date +%s)
  cmd_scan
  cmd_extract
  cmd_rank
  cmd_report
  t1=$(date +%s)
  note "run completo en $(( t1 - t0 ))s"
  cmd_verify
}

usage() {
  cat <<'TXT'
apex_corpus.sh <comando> [--root DIR] [--top N] [--incremental]
  run      scan + extract + rank + report + verify
  scan     inventario con hash SHA-256
  extract  normalizacion a texto + flat ASCII
  rank     IDF en pasada unica + scoring + dedup Jaccard
  report   reportes por documento + evidencia.jsonl + indice
  verify   integridad SHA-256, esquema JSONL y paridad de conteos
  bench    tiempo y RSS pico del arbol de procesos (propaga rc)
  llm      sintesis opcional (https://, anti-SSRF, anti-chunked DoS)

Variables:
  APEX_MAX_FILE_BYTES (8388608)   APEX_MAX_DOCX_XML_BYTES (16777216)
  APEX_MAX_LLM_RESP_BYTES (2097152)
  APEX_MAX_UNIT_CHARS (1400)      APEX_TOP (12)
  APEX_MIN_SCORE (0)              APEX_DEDUP_JACCARD (0.78)
  APEX_TIMEOUT (120)              APEX_LLM_ALLOW_LOCAL (0)
  APEX_LLM_KEY_FILE               APEX_LLM_ALLOW_HOSTS
TXT
}

main() {
  local cmd=${1:-}; (( $# > 0 )) && shift || true
  local root="$PWD"
  while (( $# )); do
    case $1 in
      --root)        root=${2:?falta valor para --root}; shift 2 ;;
      --top)         TOPN=${2:?falta valor para --top}; shift 2 ;;
      --incremental) INCREMENTAL=1; shift ;;
      -h|--help)     usage; exit 0 ;;
      *)             die "argumento desconocido: $1" ;;
    esac
  done

  is_uint "$MAX_FILE_BYTES"     || die "APEX_MAX_FILE_BYTES invalido"
  is_uint "$MAX_DOCX_XML_BYTES" || die "APEX_MAX_DOCX_XML_BYTES invalido"
  is_uint "$MAX_LLM_RESP_BYTES" || die "APEX_MAX_LLM_RESP_BYTES invalido"
  is_uint "$MAX_UNIT_CHARS"     || die "APEX_MAX_UNIT_CHARS invalido"
  is_uint "$TOPN"               || die "TOPN invalido"
  is_uint "$CMD_TIMEOUT"        || die "APEX_TIMEOUT invalido"
  is_num  "$MIN_SCORE"          || die "APEX_MIN_SCORE invalido"
  is_num  "$DEDUP_JACCARD"      || die "APEX_DEDUP_JACCARD invalido"

  case $cmd in
    run|scan|extract|rank|report|verify|bench|llm) ;;
    ""|-h|--help|help) usage; exit 0 ;;
    *) die "comando desconocido: $cmd" ;;
  esac

  local dep
  for dep in gawk jq sha256sum find sort cut unzip stat timeout realpath df head; do need "$dep"; done
  # [ZERO-FRICTION] Auto-deteccion canonica universal
  _phys_pwd="$(realpath -m "$PWD")"
  _phys_root="$(realpath -m "${root:-$PWD}")"
  if [[ "$_phys_root" == "$_phys_pwd" && -d "$_phys_pwd/docs" ]]; then
    _n=$(find "$_phys_pwd/docs" -maxdepth 1 -type f \( -iname '*.md' -o -iname '*.txt' -o -iname '*.pdf' -o -iname '*.docx' -o -iname '*.html' \) 2>/dev/null | wc -l)
    if (( _n > 0 )); then
      root="$_phys_pwd/docs"
      note "auto-detectado corpus canonico en: $root"
    fi
  fi
  # [ZERO-FRICTION] Cargar override de configuracion por carpeta si existe (.apex/config)
  if [[ -f "$root/.apex/config" ]]; then
    # shellcheck disable=SC1090
    source "$root/.apex/config"
    note "configuracion local cargada desde: $root/.apex/config"
  fi

  setup "$root"
  NDOC=$(wc -l < "$MAP" 2>/dev/null || echo 0)

  case $cmd in
    run)     cmd_run ;;
    scan)    lock; cmd_scan ;;
    extract) lock; cmd_extract ;;
    rank)    lock; cmd_rank ;;
    report)  lock; cmd_report ;;
    verify)  cmd_verify ;;
    bench)   cmd_bench ;;
    llm)     cmd_llm ;;
  esac
}

main "$@"