autoload -Uz add-zsh-hook
setopt PROMPT_SUBST

# Static options
if [[ $TERM == 'linux' ]]; then
    PS1_L='(%n@%m %~) '
    PS1_M='%2~ '
    PS1_S='%. '

    RPS1_L='( %* %? )'
    RPS1_M='( %T %? )'
    RPS1_S='( %? )'
else

    PS1_L='%F{0}%K{183} $path_icon %~ %k%F{183}%f '
    PS1_M='%F{0}%K{183} $path_icon %2~ %k%F{183}%f '
    PS1_S='%F{0}%K{183} $path_icon %. %k%F{183}%f '

    RPS1_L='%F{183}%f%F{0}%K{183} 󰥔 %* %? %k%f'
    RPS1_M='%F{183}%f%F{0}%K{183} %T %? %k%f'
    RPS1_S='%F{183}%f%F{0}%K{183} %? %k%f'
fi

# Select by width
_prompt_update() {
    [[ "$PWD" == "$HOME" ]] && path_icon='' || path_icon=''

    if (( COLUMNS > 70 )); then
        PS1=$PS1_L; RPS1=$RPS1_L
    elif (( COLUMNS > 50 )); then
        PS1=$PS1_M; RPS1=$RPS1_M
    else
        PS1=$PS1_S; RPS1=$RPS1_S
    fi
}

add-zsh-hook precmd _prompt_update
