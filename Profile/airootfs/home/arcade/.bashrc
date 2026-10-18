# Load Starship prompt
if command -v starship &>/dev/null; then
    eval "$(starship init bash)"
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
