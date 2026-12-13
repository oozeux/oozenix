# Instalador gráfico

Permite buscar paquetes, activar módulos, editar archivos, revisar cambios y aplicarlos.

```bash
./installer/run.sh
```

Si faltan las herramientas:

```bash
nix shell nixpkgs#quickshell nixpkgs#nix-search-cli -c ./installer/run.sh
```

| Comando | Función |
|---|---|
| `./installer/toggle.sh` | Abre o cierra la ventana (útil como atajo) |
| `./installer/toggle.sh --force` | Cierra aunque haya un comando en ejecución |

El backend se compila en `~/.cache/oozenix-installer/target`.

## Más detalles

- [Flujo de instalación](../installer/docs/FLUJO.md)
- [Interfaz](../installer/docs/UI.md)
- [Problemas al compilar](../installer/docs/REBUILD.md)
