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
