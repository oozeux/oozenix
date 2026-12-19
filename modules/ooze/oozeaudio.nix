{ inputs, ... }:

{
  imports = [ inputs.oozeaudio.nixosModules.default ];
  programs.oozeaudio.enable = true;
}