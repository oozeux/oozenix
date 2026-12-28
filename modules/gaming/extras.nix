{ config, lib, pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # Compatibility
  # ─────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    umu-launcher
    #vkbasalt
  ];

  #boot.kernelModules = [ "ntsync" ];

  # ─────────────────────────────────────────────
  # Gaming
  # ─────────────────────────────────────────────
  #programs.gamescope.enable = true;
  #programs.gpu-screen-recorder.enable = true;

  # ─────────────────────────────────────────────
  # Controllers
  # ─────────────────────────────────────────────
  #services.udev.packages = [ pkgs.game-devices-udev-rules ];
  #hardware.uinput.enable = true;

  #hardware.xpadneo.enable = lib.mkIf (!(config.eac.isEacSystem or false)) true;
}
