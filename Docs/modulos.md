# Módulos

Cada archivo `.nix` dentro de `modules/` se importa automáticamente.

| Quiero… | Qué hacer |
|---|---|
| Añadir un paquete | Agregarlo a `environment.systemPackages` en su categoría |
| Crear una categoría | Crear un archivo `.nix` en la carpeta adecuada |
| Desactivar un módulo | Añadir `_` al nombre: `docker.nix` → `_docker.nix` |
| Activarlo | Quitar el `_` |
| Cambiar de GPU | Elegir el módulo en `configuration.nix` |

- Usa `git add` con los archivos nuevos o renombrados.
- MangoWM y Umbriel necesitan además su input activo en `flake.nix`.
- La GPU no se importa automáticamente.

## Carpetas

| Carpeta | Contenido |
|---|---|
| `core/` | Arranque, red, idioma, usuario y permisos |
| `hardware/` | Audio, Bluetooth y GPU |
| `desktop/` | Compositores, temas y fuentes |
| `ooze/` | OozeShell, OozeLogin, OozeFiles y OozeWalls |
| `apps/` | Aplicaciones |
| `gaming/` | Steam, launchers y rendimiento |
| `development/` | Lenguajes y herramientas |
| `services/` | Flatpak, energía, impresión y almacenamiento |
| `virtualization/` | QEMU y Docker |

## Nombres en los instaladores

- `scripts/modules.conf`: módulos opcionales que ofrecen los instaladores.
- `installer/catalog/modules.meta`: nombre y descripción en la interfaz gráfica.
