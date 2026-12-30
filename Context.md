# Context.md — Wallpeipers

## Estado actual

- **Wallpeipers** (antes `wallp`): gestor ultra liviano de fondos para X11/i3 sobre `feh`; repo público **https://github.com/0Mcs/Wallpeipers** (cuenta `0Mcs`). Script bash `wallpeipers` (~10 KB, 0 daemons, 0 RAM en reposo).
- Archivos: `wallpeipers` (CLI bash; `menu` delega a `wallpeipers-tui`), `wallpeipers-tui` (Python stdlib + chafa), `install.sh` (instala ambos en `~/.local/bin` + symlinks `wallp`/`wallpaper-toggle`; crea `~/.config/Wallpeipers/collections.conf`), `README.md` (compacto, sentence case).
- Config/estado: `~/.config/Wallpeipers/collections.conf` (`todo=*16x9-1920x1080.png wallhaven-*.png`, `anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*`, `irl=forest-waterfall* wallhaven-*`), `active` y `current`.
- Fondos procesados 1920x1080 en `~/Imágenes/Wallp/` (symlink `~/Pictures`): `monika-dragon`, `subaru-bench`, `miku-classroom`, `robot-girl`, `forest-waterfall` (`*-16x9-1920x1080.png`) + anterior `wallhaven-6l5olw.png`. Originales Konachan intactos en la misma carpeta.
- CLI: `wallpeipers toggle|prev [col]`, `use <col>`, `collections`, `list [col]`, `current`, `set <archivo>`, `add <col> <archivo>...`, `menu|tui`.
- TUI (`wallpeipers menu`, archivo `wallpeipers-tui` en Python stdlib + `chafa --colors full`): pantalla alternativa transparente (se ve el fondo atenuado por la opacidad de alacritty/picom) con paleta Tokyo Night igual a Monochrome; panel centrado compacto: cabecera `Wallpeipers · <colección>` + contador, lista izquierda (Siguiente, Anterior, Colección: X ›, fondos con `●` actual) y derecha preview chafa (o bloque Colección/Fondos/Actual en acciones). Teclas: ↑/↓ mover, Enter aplicar, t siguiente, y anterior, o colecciones, k controles, q/Esc salir. **Los controles NO se muestran en el menú**: al pulsar `k` aparece la pantalla Controles centrada (grupo morado, tecla azul, descripción gris, sentence case). Ventana alacritty flotante centrada 1100x680 título `Wallpeipers`.
- Atajos i3 (`~/.config/i3/config`): `$mod+Shift+w` toggle (`wallpeipers toggle`), `$mod+Shift+b` abre TUI; sticky movido a `$mod+Shift+t`. Backups: `config.bak.20261229-wallpaper`, `config.bak.20261230-wallpeipers`. Autostart apunta a `monika-dragon-16x9-1920x1080.png`. `i3 -C` OK.
- Trampas: el entorno X actual es `DISPLAY=:0`, `XAUTHORITY=/home/u01ar/.Xauthority`; `xdotool key --window` no llega al terminal en modo raw (usar ventana enfocada); captura con `import -window` sale con fondo negro (transparencia fuera de picom).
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

## [2026-12-30] Entrada #212
- Pedido: README compacto en sentence case con carpetas `Wallpeipers`; TUI sin controles visibles (pantalla de controles con `k` al estilo Monochrome), estética Monochrome (fondo transparente, Tokyo Night, compacta) y sin título grande.
- Hecho: `wallpeipers-tui` en Python stdlib + chafa (reemplaza fzf); `~/.config/Wallpeipers` (mayúscula); README reescrito; controles ocultos hasta `k` con formato grupo/tecla/descripción sentence case; selector de colecciones; probado en vivo con capturas (main, controles, preview, colecciones). Commit pusheado.
