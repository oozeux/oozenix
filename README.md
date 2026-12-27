<div align="center">

# ❄️ OozeNix

**Configuración modular de NixOS con Flakes para escritorio, videojuegos y desarrollo.**

[![NixOS](https://img.shields.io/badge/NixOS-26.11-5277C3?style=flat-square&logo=nixos&logoColor=white)](https://nixos.org)
[![Flakes](https://img.shields.io/badge/Nix-Flakes-7EBAE4?style=flat-square&logo=nixos&logoColor=white)](flake.nix)
[![Hyprland](https://img.shields.io/badge/WM-Hyprland-58E1FF?style=flat-square&logo=hyprland&logoColor=black)](https://hyprland.org)
[![QuickShell](https://img.shields.io/badge/Shell-QuickShell-41CD52?style=flat-square&logo=qt&logoColor=white)](https://quickshell.org)

[Instalación](#instalación) · [Características](#características) · [Estructura](#estructura) · [Documentación](#documentación)

</div>

---

> [!IMPORTANT]
> Esta configuración está adaptada a un equipo concreto. Ajusta usuario, hardware y GPU antes de aplicarla en otro.

## Características

- **Modular:** cada archivo de `modules/` se importa solo. Un `_` al inicio del nombre lo desactiva.
- **Sin Home Manager:** el sistema se define con NixOS y Flakes. Los dotfiles viven en [oozedots](https://github.com/oozeux/oozedots).
- **Instalador asistido:** muestra los cambios, respalda los archivos y pregunta antes de aplicarlos.
- **Instalador gráfico:** busca paquetes, activa módulos, edita archivos y aplica cambios.
- **Actualizador:** descarga novedades y conserva tus ajustes y tu hardware.

## Qué incluye

| Área | Componentes |
|---|---|
| Escritorio | Hyprland y QuickShell. Niri, MangoWM y Umbriel son opcionales |
| Ecosistema Ooze | OozeShell, OozeLogin, OozeFiles, OozeWalls y OozeAudio |
| Gráficos | NVIDIA o AMD |
| Videojuegos | Steam con Proton GE, Heroic, Lutris, Prism Launcher, RetroArch, GameMode y MangoHud |
| Desarrollo | Rust, Python, Java, C/C++, PHP, Qt 6, VSCodium y Neovim |
| Aplicaciones | Firefox, LibreWolf, Discord, Telegram, LibreOffice, OBS Studio, mpv y VLC |
| Sistema | PipeWire, Flatpak, QEMU/virt-manager y limpieza semanal de Nix |

## Requisitos

| Requisito | Detalle |
|---|---|
| Sistema | NixOS ya instalado |
| Arquitectura | `x86_64-linux` |
| Arranque | UEFI (usa systemd-boot) |
| Herramientas | Git y conexión a internet |

## Instalación

```bash
git clone https://github.com/oozeux/oozenix.git ~/oozenix
cd ~/oozenix
chmod +x install-oozenix.sh
./install-oozenix.sh
```

El instalador configura usuario, equipo, idioma, teclado y GPU, comprueba la compilación y te deja elegir cómo aplicarla.

| Opción | Efecto |
|---|---|
| `--modules` | Solo elige compositores y módulos opcionales |
| `--no-apply` | Personaliza los archivos sin compilar ni aplicar |
| `-y`, `--yes` | Acepta las respuestas sugeridas, sin aplicar el sistema |

La instalación manual está en la [guía de instalación](Docs/instalacion.md).

## Uso diario

| Tarea | Comando |
|---|---|
| Actualizar OozeNix | `./update-oozenix.sh` |
| Abrir el instalador gráfico | `./installer/run.sh` |
| Probar cambios hasta reiniciar | `sudo nixos-rebuild test --flake .#nixos` |
| Aplicar cambios | `sudo nixos-rebuild switch --flake .#nixos` |
| Volver a la versión anterior | `sudo nixos-rebuild switch --rollback` |

## Estructura

```text
oozenix/
├── flake.nix
├── configuration.nix
├── hardware-configuration.nix
├── modules/
│   ├── core/
│   ├── hardware/
│   ├── desktop/
│   ├── ooze/
│   ├── apps/
│   ├── gaming/
│   ├── development/
│   ├── services/
│   └── virtualization/
├── installer/
├── scripts/
└── Docs/
```

## Antes de aplicar

> [!WARNING]
> Revisa estos archivos, porque afectan permisos, disco y gráficos.

| Archivo | Qué comprobar |
|---|---|
| `hardware-configuration.nix` | Debe generarse en tu propio equipo |
| `configuration.nix` | Módulo de GPU activo |
| `modules/core/polkit.nix` | Acciones permitidas sin contraseña |
| `modules/core/maintenance.nix` | Ajustes de disco y limpieza automática |
| `modules/core/locale.nix` | Zona horaria, idioma y teclado |

## Documentación

| Guía | Contenido |
|---|---|
| [Instalación](Docs/instalacion.md) | Instalación asistida y manual |
| [Actualización](Docs/actualizacion.md) | Actualizador y conflictos |
| [Módulos](Docs/modulos.md) | Activar o añadir programas |
| [Instalador gráfico](Docs/instalador-grafico.md) | Uso de la interfaz |
| [OozeLogin](Docs/oozelogin.md) | Inicio de sesión |
| [Comandos y problemas](Docs/comandos.md) | Referencia y soluciones |

---

<div align="center">

Hecho por [oozeux](https://github.com/oozeux)

</div>
