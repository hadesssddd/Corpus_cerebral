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
