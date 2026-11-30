#!/usr/bin/zsh

set -euo pipefail

opts=(' Lock' '󰤄 Suspend' '󰍃 Logout' '󰐥 Poweroff' '󰑓 Reboot' '󰆓 Hibernate')
actions=(
    'loginctl lock-session' 'systemctl suspend' 'swaymsg exit'
    'systemctl poweroff' 'systemctl reboot' 'systemctl hibernate'
)

index=$(printf '%s\n' "${opts[@]}" | fuzzel --dmenu --index)
[[ -n "$index" ]] || exit 0

action=${actions[$((index + 1))]}
exec ${=action}
