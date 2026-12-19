{
  if (ndoc <= 0) next
  t = $1; f = $2 + 0
  if (length(t) >= 7 && f >= 2 && f <= ndoc * 0.6) {
    id = log((ndoc + 1) / (f + 1))
    if (id >= 1.2) printf "%.4f\t%d\t%s\n", id, f, t
  }
}
