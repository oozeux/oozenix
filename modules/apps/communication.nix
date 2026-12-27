{ inputs, pkgs, pkgsUnstable, ... }:

{
  environment.systemPackages = with pkgs; [

   #discord

    pkgsUnstable.discord

    pkgsUnstable.discord-ptb

    discord-canary

    telegram-desktop
    thunderbird
    #vesktop
  ];
}
