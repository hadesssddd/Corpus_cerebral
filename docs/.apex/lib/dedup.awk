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
