# OozeLogin

Pantalla de inicio de sesión para greetd. Se configura en `modules/ooze/oozelogin.nix`.

| Comando | Función |
|---|---|
| `oozelogin-settings` | Abre los ajustes |
| `oozelogin-preview` | Prueba la pantalla en una ventana (contraseña: `ooze`) |
| `oozelogin-sync` | Copia colores, fondo y avatar de tu escritorio |

- Con `sync.enable = true` la sincronización es automática.
- Para editar los ajustes, tu usuario debe estar en el grupo `users`.
