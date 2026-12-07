#!/usr/bin/env bash
set -e

# Ensure UTF-8 locale is generated
if [ -f /etc/locale.gen ]; then
    sed -i 's/^#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
    locale-gen 2>/dev/null || true
fi

# Ensure /etc/group and /etc/gshadow stay in sync with system users/groups
systemd-sysusers 2>/dev/null || true
grpconv 2>/dev/null || true
pwconv 2>/dev/null || true
chown root:root /etc/sudoers /etc/sudoers.d/* 2>/dev/null || true
chmod 440 /etc/sudoers /etc/sudoers.d/* 2>/dev/null || true

# Configure Plymouth boot theme
plymouth-set-default-theme -R arcade

chown -R arcade:arcade /home/arcade 2>/dev/null || true

# Ensure Arcade user shell dotfiles
if [[ -f "/home/arcade/.zshrc" ]]; then
    # Add starship and fetch to /etc/zsh/zshrc.local so it loads cleanly alongside grml
    mkdir -p /etc/zsh
    cat << 'EOS' > /etc/zsh/zshrc.local
if [[ "${TERM:-}" != "linux" ]] && command -v starship &>/dev/null; then
    # Disable grml prompt handlers so starship prompt takes over in GUI terminals
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    eval "$(starship init zsh)"
elif [[ "${TERM:-}" == "linux" ]]; then
    # Clean, styled native Zsh prompt for tty1..tty6 (no starship)
    precmd_functions=(${precmd_functions:#prompt_*})
    RPROMPT=''
    PROMPT='%B%F{red}%n%f%F{magenta}@%f%F{cyan}%m%f %F{green}%~%f %(?.%F{green}>%f.%F{red}>%f)%b '
fi
if [[ -o interactive ]] && [ -f "$HOME/.config/fastfetch/fetch.sh" ]; then
    bash "$HOME/.config/fastfetch/fetch.sh"
fi
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
EOS
fi

# Ensure bash loads starship and fastfetch for all users
cat << 'EOS' > /etc/bash.bashrc.local
if [[ "${TERM:-}" != "linux" ]] && command -v starship &>/dev/null; then
    eval "$(starship init bash)"
elif [[ "${TERM:-}" == "linux" ]]; then
    PS1='\[\e[1;31m\]\u\[\e[1;35m\]@\[\e[1;36m\]\h \[\e[1;32m\]\w \[\e[1;32m\]>\[\e[0m\] '
fi
if [[ $- == *i* ]] && [ -f "$HOME/.config/fastfetch/fetch.sh" ]; then
    bash "$HOME/.config/fastfetch/fetch.sh"
fi
alias fastfetch='bash ~/.config/fastfetch/fetch.sh'
EOS

if ! grep -q "bash.bashrc.local" /etc/bash.bashrc 2>/dev/null; then
    echo '[ -f /etc/bash.bashrc.local ] && . /etc/bash.bashrc.local' >> /etc/bash.bashrc 2>/dev/null || true
fi

# Install Brave Origin Browser
echo "Installing Brave Origin..."
if command -v curl &>/dev/null; then
    curl -fsS https://dl.brave.com/install.sh | FLAVOR=origin sh || true
fi

# Set proper ownership for live user home
chown -R 1000:1000 /home/arcade 2>/dev/null || true
chmod -R u+rwX,go+rX /home/arcade 2>/dev/null || true
