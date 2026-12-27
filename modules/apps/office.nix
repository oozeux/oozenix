{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    xournalpp
    onlyoffice-desktopeditors
  ];
}
