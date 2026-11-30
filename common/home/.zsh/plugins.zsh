plugins=(zsh-syntax-highlighting zsh-autosuggestions)

for pl in $plugins;do
    local pl_path="/usr/share/zsh/plugins/$pl/$pl.zsh"

    if [[ -f "$pl_path" ]];then
        source "$pl_path"
    else
        if sudo pacman -S --noconfirm "$pl";then
            source "$pl_path"
        fi
    fi
done   
