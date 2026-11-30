#!/usr/bin/zsh

set -euo pipefail

pkill swaybg
swaybg -m fill -i "$(find "$HOME/.wallpapers" -type f | shuf -n 1)" &
