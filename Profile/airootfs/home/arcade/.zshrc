# Load Starship prompt
if command -v starship &>/dev/null; then
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    eval "$(starship init zsh)"
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
