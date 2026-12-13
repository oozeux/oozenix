# Actualización

## Con el actualizador (recomendado)

```bash
cd ~/oozenix
./update-oozenix.sh
```

Descarga los cambios, conserva tus ajustes y hardware, y compila.

| Opción | Efecto |
|---|---|
| `--check` | Solo informa si hay novedades |
| `--deps` | Actualiza también `flake.lock` |
| `--no-apply` | Actualiza sin compilar |
| `--force` | Continúa aunque no haya commits nuevos |
| `-y`, `--yes` | Acepta las respuestas sugeridas; no aplica el sistema |

### Si hay conflictos

Revisa los avisos del actualizador: tus cambios se conservan en el stash y en `~/.local/share/oozenix/backups`. En algunos archivos tus líneas quedan comentadas al final, bajo `Cambios locales`.

Los valores de tu equipo se guardan en `~/.local/share/oozenix/state`.

## Manual

```bash
git stash
git pull
git stash pop
sudo nixos-rebuild dry-build --flake .#nixos
sudo nixos-rebuild switch --flake .#nixos
```

Si `git stash pop` marca conflictos, resuélvelos y usa `git add` antes de compilar.

Si descargaste un ZIP, no podrás actualizar con Git: clona el repositorio.
