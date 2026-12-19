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
