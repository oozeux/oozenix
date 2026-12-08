# Interfaz del instalador

## Estructura de la ventana

La ventana es un `FloatingWindow` transparente. Todo lo visible lo dibujan estas piezas, de fuera hacia dentro:

| Bloque | Archivo | Qué dibuja |
| --- | --- | --- |
| Contenido | `Installer.qml` (`id: main`) | Fondo `Pal.bg` con las cuatro esquinas según `Pal.winRadius` |
| Encabezado | `Installer.qml` | "NixOS", la carpeta del repositorio, host, canal y botón de cierre |
| Páginas | `Installer.qml` | Una página visible a la vez según `win.tab` |
| Barra flotante | `Dock.qml` | Navegación inferior; con cambios pendientes, el botón Aplicar muestra cuántos |
| Diálogo de contraseña | `Installer.qml` (`id: pwDialog`) | Velo oscuro sobre la ventana |
| Capa superior | `Installer.qml` (`id: overlay`) | Menús desplegables |

## Paquetes (`SearchPage.qml`)

- Búsqueda: campo y categorías.
- Resultados: cuadrícula de tarjetas con Añadir o Quitar y Probar. Las columnas se ajustan al ancho.
- Botones: Quitar usa el color de error, Probar el tono suave del acento y Añadir el acento sólido. En "En mi configuración" las tarjetas son más bajas y muestran la categoría.
- Logo: el encabezado usa el icono `nix-snowflake` instalado en el sistema; si no existe, muestra ❄.
- Detalle: al pulsar una tarjeta ocupa el lugar de la cuadrícula (`detailOpen`).
- Actividad: aviso del comando en curso.
- Los cambios pendientes se revisan y deshacen en Aplicar.

## Paletas (`Pal.qml`)

Cada entrada de `themes` define los colores de una paleta; Ajustes la muestra sola. La paleta inicial es Kanagawa.

## Radio de la ventana (Ajustes, Ctrl+5)

| Valor | Resultado |
| --- | --- |
| 0 (auto) | La app dibuja esquinas cuadradas y deja que el compositor las redondee |
| 1 a 32 px | La app redondea sus propias esquinas con ese radio |

Si el radio de la app es mayor que el del compositor, quedan huecos en las esquinas. Si ves esquinas fantasma, usa el mismo valor que tu compositor:

| Compositor | Opción |
| --- | --- |
| Hyprland | `decoration:rounding` |
| niri | `geometry-corner-radius` |
| MangoWM | `border_radius` |

Se guarda como `windowRadius` en `~/.config/nix-home-installer/settings.json`.

## Reglas para mantener las esquinas limpias

- Todo hijo que llene un contenedor con `radius` y `clip: true` debe usar radios por esquina; `clip` no respeta el radio.
- No pongas un fondo con transparencia debajo de otro fondo con transparencia en la misma zona.
- Las capas que cubren el contenido (velos, diálogos) deben heredar `Pal.winRadius` en las esquinas exteriores.

## Pestañas

| Atajo | Pestaña | Contenido |
| --- | --- | --- |
| Ctrl+1 | Paquetes | Buscar, probar y añadir |
| Ctrl+2 | Módulos | Secciones plegables con todos los módulos detectados (`ModulesPage.qml`) |
| Ctrl+3 | Aplicar | Pasos, modo de aplicación, Resumen, Diff y Terminal (salida en vivo y comandos manuales) |
| Ctrl+4 | Editor | Archivos `.nix` |
| Ctrl+5 | Ajustes | Apariencia y ventana; carpeta, atajo y opciones avanzadas plegadas (`SettingsPage.qml`) |

La antigua pestaña Terminal se fusionó en Cambios: había dos pantallas con los mismos botones y la misma salida, y no quedaba claro cuál usar para instalar. Toda ejecución (validar, aplicar, probar, comandos manuales) comparte un único `Runner` y se muestra en la vista Terminal de Cambios; `showOutput()` en `Installer.qml` la abre desde cualquier lugar.

## Módulos por secciones

- El backend (`load_modules` en `main.rs`) recorre `modules/` y agrupa por carpeta. `ModulesPage.qml` ordena las secciones con `groupOrder` y toma nombre y letra de `groupInfo`; una carpeta nueva aparece sola con su nombre capitalizado.
- Cada sección es un `Section` plegable (`collapsible`, `controlled`). Todas empiezan cerradas; la búsqueda las abre (`forceOpen`).
- El interruptor de sección es de tres estados (`Toggle.partial`). Pulsarlo activa todo salvo que ya esté todo activo; solo opera sobre módulos no protegidos y disponibles, mediante `modules-set` (`setModules` en `Installer.qml`).
- Un módulo protegido (`locked`) se muestra con candado y el backend se niega a apagarlo, aunque la petición llegue por CLI.
- *Avanzado* agrupa la GPU y el cambio de versión de NixOS.

## Iconos

`Icon.qml` dibuja los iconos con `Canvas` sobre una rejilla de 24 px, sin fuentes externas. Para añadir uno, agrega una función a `shapes` con su nombre. Los iconos actuales son `search`, `grid`, `check`, `code`, `sliders`, `lock`, `chevron`, `folder` y `keyboard`.

## Reglas para secciones plegables

- Un `Section` con `collapsible` pinta su cabecera clicable; el interruptor y la insignia de la cabecera quedan por encima del área clicable.
- Si el estado abierto lo decide la página (`controlled: true`), `open` debe estar ligado a un mapa de la página y la página debe actualizar ese mapa en `onHeaderClicked`.
