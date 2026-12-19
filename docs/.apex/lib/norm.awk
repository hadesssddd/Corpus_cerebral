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
