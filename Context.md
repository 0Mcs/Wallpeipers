# Context.md — Wallpeipers

## Estado actual

- **Wallpeipers** (antes `wallp`): gestor minimalista de fondos para X11/i3 sobre `feh`; repo público **https://github.com/0Mcs/Wallpeipers** (cuenta `0Mcs`). 0 daemons, 0 RAM en reposo; todo se maneja desde la interfaz TUI.
- Archivos (raíz plana, 4 + Context.md): `wallpeipers` (único ejecutable Python stdlib + chafa, ~19,3 KB; antes separado en lanzador + `wallpeipers-tui`), `install.sh`, `README.md`, `Context.md`. Instalado solo `~/.local/bin/wallpeipers` (symlinks viejos y `wallpeipers-tui` eliminados).
- Config/estado: `~/.config/Wallpeipers/` (12 KB): `collections.conf`, `active`, `current`, `hidden/<coleccion>` (fondos quitados de una colección; `u` deshace).
- Fondos en `~/Imágenes/Wallpeipers/` (`~/Pictures/Wallpeipers`): 6 fondos útiles en la raíz (5 procesados 1920x1080 + `wallhaven-6l5olw.png`) y 12 originales/sueltos movidos a `originales/`; 76 MB. Carpeta vacía `~/Documentos/Wallp` eliminada.
- TUI (`wallpeipers` sin args o `menu`/`tui`, ventana alacritty flotante 1100x680 título `Wallpeipers`): paleta monocromática (#FFFFFF/#E0E0E0/#9C9C9C/#6E6E6E/#3A3A3A), pantalla alternativa transparente, layout responsive que recalcula cada 150 ms (SIGWINCH) y se redibuja solo al cambiar tamaño; panel centrado con altura fija (`body_h`) para que la vista previa nunca desplace el menú; preview chafa en columna derecha (se oculta si <62 columnas). Teclas: ↑/↓, Enter aplicar/abrir, t siguiente, y anterior, o colecciones, d quitar de colección, u deshacer, f abrir carpeta (xdg-open/thunar), k controles, q/Esc salir. Aplicar fondo (`t`/`y`/Enter) NO cierra la TUI. Controles ocultos hasta `k` (pantalla centrada, formato grupo/tecla/descripción sentence case).
- Comandos internos ocultos para i3: `wallpeipers toggle|prev|set` (Python los atiende sin abrir TUI). README ya no documenta comandos.
- Atajos i3 (`~/.config/i3/config`): `$mod+Shift+w` toggle, `$mod+Shift+b` abre TUI, sticky `$mod+Shift+t`. Autostart feh con ruta `~/Pictures/Wallpeipers/monika-dragon-16x9-1920x1080.png`. `i3 -C` OK, reload hecho.
- Rendimiento medido (DISPLAY=:0): `feh --bg-fill` solo 87 ms mediana; `wallpeipers toggle` 99,7 ms (+12 ms, ~14 %); preview chafa 52x14 65 ms; primer frame TUI 88 ms; TUI ~16,6 MB RSS (Python, 1 hilo); feh no queda residente. Mejorable: cachear previews entre sesiones o evitar Python si se quisiera bajar el overhead.
- Trampas: X actual `DISPLAY=:0`, `XAUTHORITY=/home/u01ar/.Xauthority`; `xdotool key --window` no llega al terminal raw (usar ventana enfocada); `import -window` captura fondo negro por transparencia; pruebas de TUI por pty fueron fiables para verificar teclas/estado; `pkill -f` mata la propia shell si el patrón aparece en el comando (anclar con `^python3 ...`).
- Gestores revisados: feh (ya instalado) el más liviano; `xwallpaper` 48,6 KiB, `hsetroot` 36 KiB; nitrogen/waypaper/azote/variety más pesados; Wayland-only descartados.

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

## [2026-12-30] Entrada #213
- Pedido: TUI responsive y centrada al redimensionar, paleta monocromática, layout estático (la preview no debe mover el menú), opciones de quitar fondos de colecciones/abrir carpeta, quitar comandos CLI (todo por interfaz), medir peso/velocidad vs feh y revisar que todo diga `Wallpeipers`.
- Hecho: `wallpeipers-tui` reescrita con layout de altura fija y recentrado al detectar resize; paleta gris; `d` quita de la colección (lista `hidden/<col>`), `u` deshace, `f` abre carpeta; aplicar fondo ya no cierra la TUI; `wallpeipers` quedó como lanzador mínimo; carpeta de fondos renombrada a `~/Imágenes/Wallpeipers`; i3 autostart actualizado y symlinks viejos borrados; medido 22 KB total, 99,7 ms vs 87 ms de feh, TUI 16,6 MB RSS y 88 ms primer frame; README sin comandos; probado en pty y con capturas a 820x470, 1098x678 y 1250x760.

## [2026-12-30] Entrada #214
- Pedido: limpiar/organizar carpetas irrelevantes y unificar lo duplicado en proyecto, GitHub y local.
- Hecho: `wallpeipers` y `wallpeipers-tui` unificados en un solo ejecutable `wallpeipers` (Python); borrado `~/.local/bin/wallpeipers-tui`; eliminada carpeta vacía `~/Documentos/Wallp`; originales movidos a `~/Imágenes/Wallpeipers/originales/` (raíz solo con fondos de colecciones); README menciona `originales/`; probado atajo y TUI. Commit y push.
