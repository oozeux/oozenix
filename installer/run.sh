#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${OOZENIX_REPO:-$(cd "$HERE/.." && pwd)}"
LEGACY_CFG="${XDG_CONFIG_HOME:-$HOME/.config}/nix-home-installer"
NEW_CFG="${XDG_CONFIG_HOME:-$HOME/.config}/oozenix-installer"
if [ -d "$LEGACY_CFG" ] && [ ! -e "$NEW_CFG" ]; then
  mv "$LEGACY_CFG" "$NEW_CFG"
fi
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/oozenix-installer/target}"

if [ -z "${OOZENIX_BACKEND:-}" ]; then
  if command -v oozenix-installer >/dev/null 2>&1; then
    OOZENIX_BACKEND="$(command -v oozenix-installer)"
  else
    OOZENIX_BACKEND="$CARGO_TARGET_DIR/release/oozenix-installer"
    stale=""
    [ -x "$OOZENIX_BACKEND" ] && stale="$(find "$HERE/src" "$HERE/Cargo.toml" -newer "$OOZENIX_BACKEND" -print -quit 2>/dev/null)"
    if [ ! -x "$OOZENIX_BACKEND" ] || [ -n "$stale" ]; then
      echo "Compilando el backend…" >&2
      command -v notify-send >/dev/null 2>&1 && notify-send -a "OozeNix" "Instalador" "Compilando el backend…" || true
      if command -v cargo >/dev/null 2>&1; then
        (cd "$HERE" && cargo build --release)
      else
        (cd "$HERE" && nix-shell -p cargo rustc gcc --run "cargo build --release")
      fi
    fi
  fi
fi

chmod +x "$HERE/ui/askpass.sh" 2>/dev/null || true

export OOZENIX_REPO="$REPO"
export OOZENIX_BACKEND
export QT_QUICK_CONTROLS_STYLE=Basic

if ! command -v nix-search >/dev/null 2>&1; then
  echo "Aviso: nix-search no está en PATH. Prueba: nix shell nixpkgs#nix-search-cli -c $0" >&2
fi

exec quickshell -p "$HERE/ui" "$@"
