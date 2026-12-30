#!/bin/bash
# Instala Wallpeipers en ~/.local/bin y prepara la config (idempotente)
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin"
CFG="${WALLP_CONFIG_DIR:-$HOME/.config/wallpeipers}"
mkdir -p "$BIN" "$CFG"
install -m 755 "$SRC/wallpeipers" "$BIN/wallpeipers"
ln -sf "$BIN/wallpeipers" "$BIN/wallp"
ln -sf "$BIN/wallpeipers" "$BIN/wallpaper-toggle"
if [ ! -f "$CFG/collections.conf" ]; then
  cat > "$CFG/collections.conf" <<'EOF'
# nombre=patrones (glob dentro de ~/Pictures/Wallp)
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
EOF
fi
echo "Instalado: $BIN/wallpeipers (+ symlinks wallp y wallpaper-toggle)"
echo "Para el atajo en i3 (~/.config/i3/config):"
echo "  bindsym \$mod+Shift+w exec --no-startup-id $BIN/wallpeipers toggle"
echo "Edita colecciones en: $CFG/collections.conf"
