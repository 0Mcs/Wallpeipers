# wallp

Colecciones de fondos de pantalla sobre [feh](https://feh.finalrewind.org/) para X11/i3. Ultra liviano: es un script bash (~100 líneas, 0 daemons, 0 RAM en reposo) que llama a `feh --bg-fill`.

## Instalar

```bash
git clone https://github.com/0Mcs/wallp.git ~/.local/share/wallp
~/.local/share/wallp/install.sh
```

Requisitos: `feh`; para el menú TUI: `fzf` y `chafa` (ya usados por GopherTube). Nada de daemons ni dependencias pesadas.

Atajos recomendados en `~/.config/i3/config`:

```
bindsym $mod+Shift+w exec --no-startup-id ~/.local/bin/wallp toggle
bindsym $mod+Shift+b exec --no-startup-id alacritty --title wallp -e ~/.local/bin/wallp menu
for_window [title="^wallp$"] floating enable, resize set 1100 680, move position center
```

## Uso

### Menú TUI (`wallp menu`)

Ventana flotante centrada con `fzf` + vista previa de la imagen con `chafa` (TrueColor). Muestra colección activa, fondo actual y lista con ✓ en el que está puesto. Teclas:

- `Enter`: aplicar el fondo seleccionado / ejecutar Siguiente, Anterior o Colección
- `Ctrl-T`: siguiente en la colección activa
- `Ctrl-Y`: anterior
- `Ctrl-O`: cambiar colección activa (vuelve al menú)
- `Esc`: salir

Solo usa `fzf` y `chafa` ya instalados; el script no agrega dependencias ni procesos en reposo.

### CLI

```bash
wallp toggle            # siguiente fondo de la colección activa (default: todo)
wallp prev              # anterior
wallp toggle anime      # siguiente dentro de "anime" sin cambiar la activa
wallp use anime         # deja "anime" como colección activa (la que usa Super+Shift+W)
wallp collections       # lista colecciones y cuántos fondos tiene cada una
wallp list [col]        # lista fondos (marca el actual con >)
wallp current           # fondo actual
wallp set archivo.png   # poner un archivo exacto
wallp add irl foto.png  # agregar un archivo a una colección
```

## Colecciones

Archivo `~/.config/wallp/collections.conf`, una línea por colección:

```
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
```

Los patrones son globs (relativos a las carpetas de `WALLP_DIRS`, por defecto `~/Pictures/Wallp`). Al agregar archivos nuevos que coincidan con un patrón aparecen solos en la colección.

## Cómo funciona (feh)

- `feh --bg-fill archivo` escala y recorta para llenar la pantalla (1920x1080) y **escribe `~/.fehbg`** con el último comando; `screenctl`/autostart pueden re-aplicarlo con `sh ~/.fehbg`.
- Modos: `--bg-fill` (llenar recortando), `--bg-max` (caber con bordes), `--bg-scale` (estirar), `--bg-center`, `--bg-tile`.
- feh **no tiene base de datos** de fondos ni colecciones: cada archivo se pasa explícitamente. Por eso las colecciones y el estado viven en este script (`~/.config/wallp/current`, `active`).
- Para calidad exacta en pantalla 1920x1080 conviene que el archivo ya esté a 1920x1080 (PNG); feh no reescala si coincide, se ve 1:1 sin pérdida. Si un fondo original tiene otra resolución/barras negras, primero se procesa (recorte a 16:9 + Lanczos, o Upscayl si es menor a 1080p) y el resultado se guarda como `*-16x9-1920x1080.png`.
