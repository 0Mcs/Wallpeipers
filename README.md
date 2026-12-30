# Wallpeipers

Gestor ultra liviano de fondos de pantalla para X11/i3 sobre `feh`, con colecciones y una interfaz TUI compacta (Python stdlib + `chafa`). Sin daemons, sin RAM en reposo y sin dependencias pesadas.

## Instalación

```bash
git clone https://github.com/0Mcs/Wallpeipers.git ~/.local/share/Wallpeipers
~/.local/share/Wallpeipers/install.sh
```

Requiere `feh` y `chafa`. Instala `~/.local/bin/wallpeipers`, `wallpeipers-tui` y los symlinks `wallp` y `wallpaper-toggle`.

Atajos recomendados en `~/.config/i3/config`:

```
bindsym $mod+Shift+w exec --no-startup-id ~/.local/bin/wallpeipers toggle
bindsym $mod+Shift+b exec --no-startup-id alacritty --title Wallpeipers -e ~/.local/bin/wallpeipers menu
for_window [title="^Wallpeipers$"] floating enable, resize set 1100 680, move position center
```

## Interfaz

Se abre con `wallpeipers menu` o con **Super+Shift+B** (ventana flotante centrada). Muestra la colección activa, la lista de fondos, el actual marcado con `●` y una vista previa en `chafa`. Navega con flechas, aplica con `Enter` y pulsa **`k`** para ver los controles.

## Comandos

```bash
wallpeipers toggle [col]   # siguiente fondo de la colección activa
wallpeipers prev [col]     # fondo anterior
wallpeipers use <col>      # elige la colección activa
wallpeipers collections    # lista colecciones y cuántos fondos tienen
wallpeipers list [col]     # lista fondos (marca el actual con >)
wallpeipers current        # fondo actual
wallpeipers set archivo    # aplica un archivo exacto
wallpeipers add <col> ...  # agrega archivos a una colección
wallpeipers menu           # abre la interfaz
```

## Colecciones

Se editan en `~/.config/Wallpeipers/collections.conf`, una por línea:

```
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
```

Los patrones son globs dentro de `~/Pictures/Wallp` (`WALLP_DIRS` para cambiarla). Los fondos nuevos que coincidan aparecen solos.

## Cómo funciona

- `feh --bg-fill archivo` llena la pantalla y guarda `~/.fehbg` para que `screenctl` pueda reaplicarlo.
- feh no guarda colecciones; el estado vive en `~/.config/Wallpeipers/` (`active`, `current`).
- Para calidad perfecta en 1920x1080 los fondos deben estar ya a 1920x1080; si un original trae otra resolución o barras negras, se procesa antes (recorte 16:9 + Lanczos, o Upscayl si es menor a 1080p).
