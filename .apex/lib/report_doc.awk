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
