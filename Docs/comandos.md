# Comandos y problemas

## Comandos

Ejecútalos desde la carpeta del repositorio.

| Comando | Función |
|---|---|
| `sudo nixos-rebuild dry-build --flake .#nixos` | Comprueba sin compilar ni activar |
| `sudo nixos-rebuild build --flake .#nixos` | Compila sin activar |
| `sudo nixos-rebuild test --flake .#nixos` | Activa hasta reiniciar |
| `sudo nixos-rebuild switch --flake .#nixos` | Activa de forma permanente |
| `sudo nixos-rebuild boot --flake .#nixos` | Activa en el próximo arranque |
| `sudo nixos-rebuild switch --rollback` | Vuelve a la versión anterior |
| `nix flake update` | Actualiza las dependencias |

## Problemas

- **Falla la pantalla de inicio:** entra a una TTY (`Ctrl+Alt+F2`) y haz rollback.
- **Cambios de compositor o inicio de sesión:** usa `boot` y reinicia para no cerrar tu sesión de golpe.
- **Nix no encuentra un archivo:** regístralo con `git add`.

## Revisa antes de aplicar

- `modules/core/polkit.nix`: acciones permitidas sin contraseña.
- `modules/core/maintenance.nix`: que los ajustes Btrfs correspondan a tu disco.
- `modules/hardware/gpu/nvidia.nix`: que sus variables no contradigan las del compositor.
