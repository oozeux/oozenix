# SECCION: OOZEWALLS

{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.oozewalls.overlays.default ];
  environment.systemPackages = [ pkgs.oozewalls ];
}