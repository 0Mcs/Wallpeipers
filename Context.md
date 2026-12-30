# Context.md — Wallpeipers

## Estado actual

- **Wallpeipers** (antes `wallp`): gestor ultra liviano de fondos para X11/i3 sobre `feh`; repo público **https://github.com/0Mcs/Wallpeipers** (cuenta `0Mcs`). Script bash `wallpeipers` (~10 KB, 0 daemons, 0 RAM en reposo).
- Archivos: `wallpeipers` (CLI bash; `menu` delega a `wallpeipers-tui`), `wallpeipers-tui` (Python stdlib + chafa), `install.sh` (instala ambos en `~/.local/bin` + symlinks `wallp`/`wallpaper-toggle`; crea `~/.config/Wallpeipers/collections.conf`), `README.md` (compacto, sentence case).
- Config/estado: `~/.config/Wallpeipers/collections.conf` (`todo=*16x9-1920x1080.png wallhaven-*.png`, `anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*`, `irl=forest-waterfall* wallhaven-*`), `active` y `current`.
- Fondos procesados 1920x1080 en `~/Imágenes/Wallp/` (symlink `~/Pictures`): `monika-dragon`, `subaru-bench`, `miku-classroom`, `robot-girl`, `forest-waterfall` (`*-16x9-1920x1080.png`) + anterior `wallhaven-6l5olw.png`. Originales Konachan intactos en la misma carpeta.
- CLI: `wallpeipers toggle|prev [col]`, `use <col>`, `collections`, `list [col]`, `current`, `set <archivo>`, `add <col> <archivo>...`, `menu|tui`.
- TUI (`wallpeipers menu`): `fzf` (borde redondeado, Tokyo Night, `--with-nth=1 --delimiter=$'\t'`) + `chafa --colors full` de preview directo (~67 ms); acciones Siguiente/Anterior/Colección + lista con ✓ actual; Enter aplica/ejecuta, Ctrl-T siguiente, Ctrl-Y anterior, Ctrl-O cambia colección activa, Esc sale. Ventana alacritty flotante centrada 1100x680 (`--title Wallpeipers`, regla `for_window [title="^Wallpeipers$"]`).
- Atajos i3 (`~/.config/i3/config`): `$mod+Shift+w` toggle (`wallpeipers toggle`), `$mod+Shift+b` abre TUI; sticky movido a `$mod+Shift+t`. Backups: `config.bak.20261229-wallpaper`, `config.bak.20261230-wallpeipers`. Autostart apunta a `monika-dragon-16x9-1920x1080.png`. `i3 -C` OK.
- Trampas: `fzf --with-nth=1` necesita `--delimiter=$'\t'`; placeholders `{2}` no sirven con `--with-nth` (se usa `_preview_line {}`); tras `i3-msg reload` el primer `xdotool` puede perderse; el entorno X actual es `DISPLAY=:0`, `XAUTHORITY=/home/u01ar/.Xauthority`.
- Gestores revisados: feh (ya instalado) el más liviano; `xwallpaper` 48,6 KiB (por salida RandR), `hsetroot` 36 KiB; nitrogen/waypaper/azote/variety más pesados; Wayland-only descartados.

## Bitácora

## [2026-12-29] Entrada #207
- Fondo Monika+dragón desde PNG 5180x2580: barras negras 57 px fuera, recorte 16:9 sesgado derecha, Lanczos 1920x1080; `wallpaper-toggle` y atajo.

## [2026-12-30] Entrada #208
- Atajo a `$mod+Shift+w`, sticky a `$mod+Shift+t`; 4 Konachan nuevas procesadas a 1920x1080 (`robot-girl` con Upscayl remacri-4x ×2); `subaru-bench`, `miku-classroom`, `forest-waterfall`.

## [2026-12-30] Entrada #209
- Prototipo `wallp` con colecciones sobre feh; repo GitHub `0Mcs/wallp`.

## [2026-12-30] Entrada #210
- Menú TUI con fzf + chafa, ventana flotante centrada, atajo `$mod+Shift+b`.

## [2026-12-30] Entrada #211
- Renombrado todo a **Wallpeipers**: carpeta `~/Documentos/Opencode/Wallpeipers`, repo GitHub `0Mcs/Wallpeipers`, comando `wallpeipers` (+ symlinks `wallp`/`wallpaper-toggle`), config `~/.config/wallpeipers`, i3 y README; sesión movida a este proyecto.
