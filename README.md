# Wallpeipers

Gestor minimalista de fondos de pantalla para X11/i3 sobre `feh`, pesa alrededor de 22 KB, con colecciones y una interfaz TUI monocromática centrada (Python stdlib + `chafa`). Sin daemons, sin RAM en reposo y sin dependencias pesadas.

## Instalación

```bash
git clone https://github.com/0Mcs/Wallpeipers.git ~/.local/share/Wallpeipers
~/.local/share/Wallpeipers/install.sh
```

Requiere `feh` y `chafa`.

## Uso

Abre la interfaz con **super+shift+b**. Todo se maneja desde ahí: cambiar de fondo, elegir colección, quitar fondos de una colección o abrir la carpeta de fondos.

Pulsa **`k`** dentro de la interfaz para ver los controles.

## Fondos y colecciones

Los fondos viven en `~/Pictures/Wallpeipers` (1920x1080 en 16:9 para máxima calidad); los originales sin procesar quedan en `originales/`. Las colecciones se definen en `~/.config/Wallpeipers/collections.conf`, una por línea:

```
todo=*16x9-1920x1080.png wallhaven-*.png
anime=monika-dragon* subaru-bench* miku-classroom* robot-girl*
irl=forest-waterfall* wallhaven-*
```

Cada línea es `nombre=patrón glob ...`; los fondos nuevos que coincidan aparecen solos. El estado (`active`, `current`, `hidden/`) vive en `~/.config/Wallpeipers`.

## Cómo funciona

`feh --bg-fill archivo` llena la pantalla y guarda `~/.fehbg` para que `screenctl` pueda reaplicarlo. Wallpeipers solo aporta colecciones, estado y la interfaz; no deja procesos en segundo plano.
