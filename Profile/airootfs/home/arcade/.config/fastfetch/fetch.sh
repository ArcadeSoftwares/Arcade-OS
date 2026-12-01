#!/usr/bin/env bash
# ── Arcade Linux Terminal Fetch ──

IMG="${1:-/usr/share/calamares/branding/arcade/arcade-logo.png}"
IMG_COLS=32
IMG_ROWS=16

if [[ "${TERM:-}" == "linux" ]]; then
    # Linux virtual console (tty1..tty6): solid block symbols (no random ASCII letters) + 16-color palette
    mapfile -t img < <(chafa "$IMG" \
      --size "${IMG_COLS}x${IMG_ROWS}" \
      --symbols solid \
      --colors 16 \
      --dither none \
      2>/dev/null)
    CFG="$HOME/.config/fastfetch/config-tty.jsonc"
else
    # Wayland / GUI terminal: full-color sextant chafa + Nerd Font fastfetch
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
