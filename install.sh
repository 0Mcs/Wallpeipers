#!/bin/bash
# Instala Wallpeipers en ~/.local/bin y prepara la config (idempotente)
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin"
CFG="${WALLPEIPERS_CONFIG_DIR:-$HOME/.config/Wallpeipers}"
mkdir -p "$BIN" "$CFG" "$HOME/Pictures/Wallpeipers"
install -m 755 "$SRC/wallpeipers" "$BIN/wallpeipers"
install -m 755 "$SRC/wallpeipers-tui" "$BIN/wallpeipers-tui"
if [ ! -f "$CFG/collections.conf" ]; then
  cat > "$CFG/collections.conf" <<'EOC'
# nombre=patrones (glob dentro de ~/Pictures/Wallpeipers)
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
EOC
fi
echo "Instalado en $BIN/Wallpeipers"
echo "Atajo para ~/.config/i3/config:"
echo "  bindsym \$mod+Shift+b exec --no-startup-id alacritty --title Wallpeipers -e $BIN/wallpeipers menu"
echo "  for_window [title=\"^Wallpeipers\$\"] floating enable, resize set 1100 680, move position center"
echo "Colecciones: $CFG/collections.conf"
