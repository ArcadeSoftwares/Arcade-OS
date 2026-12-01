# Load Starship prompt (GUI terminals only; clean native prompt on tty1)
if [[ "${TERM:-}" != "linux" ]] && command -v starship &>/dev/null; then
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    eval "$(starship init zsh)"
elif [[ "${TERM:-}" == "linux" ]]; then
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    PROMPT='%B%F{red}%n%f%F{magenta}@%f%F{cyan}%m%f %F{green}%~%f %(?.%F{green}>%f.%F{red}>%f)%b '
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
