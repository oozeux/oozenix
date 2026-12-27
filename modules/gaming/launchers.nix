
{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    # ─────────────────────────────────────────
    # Launchers
    # ─────────────────────────────────────────
    heroic
    lutris

    inputs.twintaillauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

    # ─────────────────────────────────────────
    # PrismLauncher
    # ─────────────────────────────────────────
    (prismlauncher.override {
      jdks = [
        temurin-bin-25
        temurin-bin-21
        temurin-bin-17
        temurin-bin-8
      ];
    })

    # ─────────────────────────────────────────
    # Nintendo Emulation
    # ─────────────────────────────────────────

    # Nintendo 3DS (Standalone)
    azahar

    # Nintendo GameCube / Wii (Standalone)
    dolphin-emu

    # Nintendo DS (Standalone)
    melonds

    # ─────────────────────────────────────────
    # RetroArch + Cores
    # ─────────────────────────────────────────
    (retroarch.withCores (cores: with cores; [

      # Nintendo Entertainment System
      nestopia
      fceumm
      mesen

      # Super Nintendo
      snes9x
      bsnes

      # Nintendo 64
      mupen64plus

      # Game Boy / Game Boy Colors
      gambatte
      sameboy

      # Game Boy Advance
      mgba

      # Nintendo DS
      melonds
      desmume

      # GameCube / Wii
      dolphin

      # Sony PlayStation
      beetle-psx-hw

      # Sega
      genesis-plus-gx

    ]))
  ];
}
