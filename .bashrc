#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

export HYPRSHOT_DIR="$HOME/Pictures/Screenshots"

export QT_QPA_PLATFORMTHEME='qt6ct'
export QT_STYLE_OVERRIDE='kvantum'

export OZONE_PLATFORM=wayland
export ELECTRON_ENABLE_WAYLAND=1

if [[ -n "$KITTY_PID" ]]; then
    random_png=$(find ~/Pictures/logos -name "*.png" | shuf -n 1)
    if [ -n "$random_png" ]; then
        fastfetch --kitty-direct "$random_png" --logo-width 45
    else
        fastfetch
    fi
fi
#Keep this line last always
eval "$(starship init bash)"
