{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.ooze-files.packages.${pkgs.stdenv.hostPlatform.system}.default
      # Archives
    _7zz
    kdePackages.ark
    unzip
    zip
    unrar
  ];
}
