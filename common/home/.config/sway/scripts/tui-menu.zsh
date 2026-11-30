#!/usr/bin/zsh

set -euo pipefail
 

opts=('  Impala' ' Yazi' '󰝚 Cmus' '󰕾 Wiremix' ' Btop' '󰌌 Ttyper' ' Bc')
ids=('impala' 'yazi' 'cmus' 'wiremix' 'btop' 'ttyper' 'bc')

index=$(printf '%s\n' "${opts[@]}" | fuzzel --dmenu --index)
[[ -n "$index" ]] || exit 0

program=${ids[$((index + 1))]}
foot $program
