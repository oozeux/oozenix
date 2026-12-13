{ pkgs, inputs, ... }:

{
  # ─────────────────────────────────────────────
  # Steam Configuration
  # ─────────────────────────────────────────────

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
  ];

    # Steam Millennium
    # package = pkgs.millennium-steam;

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}