#!/usr/bin/env bash
# ── Arcade Linux Terminal Fetch ──

IMG="${1:-/usr/share/calamares/branding/arcade/arcade-logo.png}"

if [[ "${TERM:-}" == "linux" ]]; then
    # Linux virtual console (tty1..tty6): crisp Neon Arch/Arcade ASCII logo (no blurry console blocks)
    R='\033[1;31m'
    M='\033[1;35m'
    C='\033[1;36m'
    G='\033[1;32m'
    W='\033[1;37m'
    N='\033[0m'
    IMG_COLS=34
    img=(
        "$(printf "${W}                /\\                ${N}")"
        "$(printf "${W}               /  \\               ${N}")"
        "$(printf "${R}              /\\   \\              ${N}")"
        "$(printf "${R}             /  \\   \\             ${N}")"
        "$(printf "${R}            /    \\   \\            ${N}")"
        "$(printf "${M}           /      \\   \\           ${N}")"
        "$(printf "${M}          /   /\\   \\   \\          ${N}")"
        "$(printf "${M}         /   /  \\   \\   \\         ${N}")"
        "$(printf "${C}        /   /    \\   \\   \\        ${N}")"
        "$(printf "${C}       /   /  __  \\   \\   \\       ${N}")"
        "$(printf "${C}      /   /  /  \\  \\   \\   \\      ${N}")"
        "$(printf "${G}     /   /  /    \\  \\   \\   \\     ${N}")"
        "$(printf "${G}    /   /  /      \\  \\   \\   \\    ${N}")"
        "$(printf "${G}   /   /  /        \\  \\   \\   \\   ${N}")"
        "$(printf "${C}  /___/__/          \\__\\___\\___\\  ${N}")"
        "$(printf "${M}      [  A R C A D E   O S  ]     ${N}")"
    )
    CFG="$HOME/.config/fastfetch/config-tty.jsonc"
else
    # Wayland / GUI terminal: full-color sextant chafa + Nerd Font fastfetch
    IMG_COLS=32
    IMG_ROWS=16
    mapfile -t img < <(chafa "$IMG" \
      --size "${IMG_COLS}x${IMG_ROWS}" \
      --symbols sextant+half+block+quad \
      --colors full \
      --color-space din99d \
      --dither none \
      --work 9 \
      --threshold 0.5 \
      2>/dev/null)
    CFG="$HOME/.config/fastfetch/config.jsonc"
fi

mapfile -t info < <(fastfetch --config "$CFG" --logo none --pipe false 2>/dev/null)

lines=${#img[@]}
(( ${#info[@]} > lines )) && lines=${#info[@]}

echo ""
for (( i=0; i<lines; i++ )); do
    img_line="${img[$i]:-}"
    info_line="${info[$i]:-}"

    if [[ -n "$img_line" ]]; then
        printf '%s\e[0m  %s\n' "$img_line" "$info_line"
    else
        printf '%*s  %s\n' "$IMG_COLS" "" "$info_line"
    fi
done
echo ""
