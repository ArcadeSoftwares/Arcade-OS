# Load Starship prompt (GUI terminals only; keep tty1 clean)
if [[ "${TERM:-}" != "linux" ]] && command -v starship &>/dev/null; then
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    eval "$(starship init zsh)"
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
