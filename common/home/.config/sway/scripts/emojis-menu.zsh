#!/usr/bin/zsh

set -euo pipefail

SOURCE_URL='https://raw.githubusercontent.com/muan/unicode-emoji-json/main/data-by-emoji.json'
EMOJIS_FILE="$HOME/.local/share/emojis"

if [ ! -s "$EMOJIS_FILE" ];then
    notify-send "Loading emojis. Please, wait..."
    curl https://raw.githubusercontent.com/muan/unicode-emoji-json/main/data-by-emoji.json \
    | jq -r 'to_entries[] | "\(.key) \(.value.name): \(.value.group)"' \
    > "$EMOJIS_FILE"
fi

selected="$(cat "$EMOJIS_FILE" | fuzzel -d)"

wl-copy "$(echo "$selected" | grep -Po '^\X')"
