# Load Starship prompt (GUI terminals only; clean native prompt on tty1)
if [[ "${TERM:-}" != "linux" ]] && command -v starship &>/dev/null; then
    eval "$(starship init bash)"
elif [[ "${TERM:-}" == "linux" ]]; then
    PS1='\[\e[1;31m\]\u\[\e[1;35m\]@\[\e[1;36m\]\h \[\e[1;32m\]\w \[\e[1;32m\]>\[\e[0m\] '
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
