# Extras de gaming

Módulo: `modules/gaming/extras.nix`. Para desactivarlo, renómbralo a `_extras.nix`.

## Compatibility

| Elemento | Para qué sirve | Cómo usarlo |
|---|---|---|
| `umu-launcher` | Proton fuera de Steam | `umu-run juego.exe` |
| `winetricks` | Instalar dependencias de Windows | `winetricks` |
| `bottles` | Programas de Windows en entornos separados | Abrir Bottles |
| `vkbasalt` | Nitidez y color en juegos Vulkan | `ENABLE_VKBASALT=1 %command%` en Steam |
| `ntsync` | Mejor sincronización en juegos de Windows | Automático si Proton o Wine lo soportan |

## Gaming

| Elemento | Para qué sirve | Cómo usarlo |
|---|---|---|
| `gamescope` | Escalado y límite de FPS | `gamescope -f -- %command%` en Steam |
| `gpu-screen-recorder` | Grabar con NVENC | `gpu-screen-recorder` |
| Grupo `gamemode` | Permite a GameMode ajustar la CPU | `gamemoderun %command%` en Steam |

## Controllers

| Elemento | Para qué sirve |
|---|---|
| `game-devices-udev-rules` y `uinput` | Reconocer más mandos |
| `xpadneo` | Mandos Xbox por Bluetooth, solo en el arranque normal |

En el arranque EAC no carga `xpadneo`, porque ese kernel solo acepta módulos firmados.

