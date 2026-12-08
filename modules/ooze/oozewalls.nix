# SECCION: OOZEWALLS
# IPC: environment.systemPackages
# { pkgs, inputs, ... }:
# {
#   environment.systemPackages = [
#     inputs.oozewalls.packages.${pkgs.stdenv.hostPlatform.system}.default
#   ];
# }

{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.oozewalls.overlays.default ];
  environment.systemPackages = [ pkgs.oozewalls ];
}