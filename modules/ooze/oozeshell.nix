{ pkgs, inputs, ... }:
  
{
  imports = [ inputs.oozeshell.nixosModules.default ];
  programs.oozeshell.enable = true;

  environment.systemPackages = with pkgs; [
    wlr-randr
    gdbuspp
    wlopm
    inputs.oozepm.packages.${pkgs.stdenv.hostPlatform.system}.default

  ];
}