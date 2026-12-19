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
