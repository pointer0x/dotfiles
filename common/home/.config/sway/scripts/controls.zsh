#!/usr/bin/zsh

set -euo pipefail

control=$1
value=$2

get_value() {
    local control=$1
    
    if [[ $control == 'volume' ]]; then
        echo "$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{ printf "%d", $2 * 100 }')"
    elif [[ $control == 'brightness' ]]; then
        local value="$(brightnessctl -m | awk -F',' '{ print $4 }')"
        echo "${value//\%/}"
    fi
}

notify() {
    local control=$1
    local value="$(get_value $control)"

    notify-send -h "string:x-canonical-private-synchronous:$control" \
                -h "int:value:$value" \
                "$([[ $control == 'volume' ]] && echo '  Volume ' || echo '󰃟 Brightness ') ${value}%"
}

if [[ $control == 'volume' ]]; then
    wpctl set-volume @DEFAULT_AUDIO_SINK@ $value
    notify 'volume'
elif [[ $control == "brightness" ]]; then
    brightnessctl set $value
    notify 'brightness'
fi

