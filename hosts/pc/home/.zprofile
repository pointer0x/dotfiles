#!/usr/bin/zsh

if [[ "$(tty)" == "/dev/tty1" ]];then
    export MOZ_ENABLE_WAYLAND=1
    export QT_QPA_PLATFORM=wayland
    export GDK_BACKEND=wayland

    export XDG_CONFIG_HOME="$HOME/.config"
    export XDG_CACHE_HOME="$HOME/.cache"
    export XDG_DATA_HOME="$HOME/.local/share"
    export XDG_STATE_HOME="$HOME/.local/state"
    export SSH_AUTH_SOCK=${XDG_RUNTIME_DIR}/ssh-agent.socket

    export EDITOR='nvim'
    export PAGER='less -R'

    exec sway --unsupported-gpu
fi
