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
