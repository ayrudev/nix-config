# First read: remember every generation's Default and nvidia entries
NR == FNR {
  if (/^\/\/\+?Generation /) { gen = $2 + 0; if (!newest) newest = gen }
  if (/^\//) name = ""
  if ($0 == "/NixOS") name = "top"
  if (/^\/\/\/(Default|nvidia)$/) { name = substr($0, 4); next }
  if (/^#/) name = ""
  if (name == "top" && /^cmdline:/) top = $0
  if (name != "" && name != "top" && NF) {
    body[gen, name] = body[gen, name] "\n" $0
    if (/^cmdline:/) cmd[gen, name] = $0
    gens[gen] = 1
  }
  next
}
# Which generation is the current one?
FNR == 1 {
  use = 0
  for (g in gens)
    if ((cmd[g, "Default"] == top || cmd[g, "nvidia"] == top) && g + 0 > use) use = g + 0
  if (!use) use = newest
  wrong = (cmd[use, "nvidia"] == top && cmd[use, "Default"] != "")
}
# Second read: write the menu
/^[\/#]/ { skip = 0 }
$0 == "/NixOS" && wrong { print "/NixOS" body[use, "Default"]; skip = 1 }
/^\/\+NixOS generations/ && body[use, "nvidia"] != "" { print "/NixOS (nvidia)" body[use, "nvidia"] }
!skip { print }
