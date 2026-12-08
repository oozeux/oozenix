{ inputs, ... }:

{
  imports = [ inputs.oozeshell.nixosModules.default ];
  programs.oozeshell.enable = true;
}