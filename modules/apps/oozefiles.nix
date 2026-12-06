{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    #OozeFiles
    inputs.ooze-files.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Archives
    kdePackages.ark
    unzip
    zip
    unrar

  ];
}
