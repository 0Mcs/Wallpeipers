#!/bin/bash
# Instala Wallpeipers en ~/.local/bin y prepara la config (idempotente)
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin"
CFG="${WALLP_CONFIG_DIR:-$HOME/.config/Wallpeipers}"
mkdir -p "$BIN" "$CFG"
install -m 755 "$SRC/wallpeipers" "$BIN/wallpeipers"
install -m 755 "$SRC/wallpeipers-tui" "$BIN/wallpeipers-tui"
ln -sf "$BIN/wallpeipers" "$BIN/wallp"
ln -sf "$BIN/wallpeipers" "$BIN/wallpaper-toggle"
if [ ! -f "$CFG/collections.conf" ]; then
  cat > "$CFG/collections.conf" <<'EOC'
# nombre=patrones (glob dentro de ~/Pictures/Wallp)
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
EOC
fi
echo "Instalado: $BIN/wallpeipers (+ wallpeipers-tui y symlinks wallp/wallpaper-toggle)"
echo "Atajos para ~/.config/i3/config:"
echo "  bindsym \$mod+Shift+w exec --no-startup-id $BIN/wallpeipers toggle"
echo "  bindsym \$mod+Shift+b exec --no-startup-id alacritty --title Wallpeipers -e $BIN/wallpeipers menu"
echo "  for_window [title=\"^Wallpeipers\$\"] floating enable, resize set 1100 680, move position center"
echo "Colecciones: $CFG/collections.conf"
