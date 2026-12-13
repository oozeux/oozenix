# Instalación

Si ya usabas una versión anterior, renombra su carpeta y clona esta como `~/oozenix`.

## Con el instalador (recomendado)

Ejecuta `./install-oozenix.sh`. Detecta tu equipo, muestra cada cambio y pregunta antes de aplicarlo.

1. Comprueba los requisitos.
2. Configura usuario, nombre del equipo, zona horaria, idioma y teclado.
3. Selecciona el módulo de GPU y genera `hardware-configuration.nix`.
4. Prueba la compilación y te deja elegir `boot`, `test` o `switch`.

| Opción | Efecto |
|---|---|
| `--modules` | Solo elige compositores y módulos opcionales |
| `--no-apply` | Personaliza los archivos sin compilar ni aplicar |
| `-y`, `--yes` | Acepta las respuestas sugeridas; no aplica el sistema |

Los respaldos se guardan en `~/.local/share/oozenix/backups`.

## Manual

1. Genera la configuración de tu hardware:
   ```bash
   sudo nixos-generate-config --show-hardware-config > hardware-configuration.nix
   ```
2. Busca `oozenix` y cambia solo lo que sea tu usuario o `/home/oozenix`:
   ```bash
   grep -RIn --include='*.nix' 'oozenix' .
   ```
3. Revisa `flake.nix`, `modules/core/networking.nix` y la GPU en `configuration.nix`.
4. Registra los archivos y aplica:
   ```bash
   git add -A
   sudo nixos-rebuild dry-build --flake .#nixos
   sudo nixos-rebuild switch --flake .#nixos
   ```

No cambies `system.stateVersion`.
