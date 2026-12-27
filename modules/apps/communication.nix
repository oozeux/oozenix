{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    discord
    # Bug Temporal Fix Discord 
  #   (discord.override {
  #   unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
  #     nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
  #     postInstall = (old.postInstall or "") + ''
  #       for app in $out/opt/*/; do
  #         jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
  #           "$app/resources/build_info.json" > build_info.json
  #         install -m444 build_info.json "$app/resources/build_info.json"
  #       done
  #     '';
  #   });
  # })
  #   (discord-ptb.override {
  #   unwrappedDiscord = pkgs.discord-ptb.unwrappedDiscord.overrideAttrs (old: {
  #     nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
  #     postInstall = (old.postInstall or "") + ''
  #       for app in $out/opt/*/; do
  #         jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
  #           "$app/resources/build_info.json" > build_info.json
  #         install -m444 build_info.json "$app/resources/build_info.json"
  #       done
  #     '';
  #   });
  # })
  #   (discord-canary.override {
  #   unwrappedDiscord = pkgs.discord-canary.unwrappedDiscord.overrideAttrs (old: {
  #     nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
  #     postInstall = (old.postInstall or "") + ''
  #       for app in $out/opt/*/; do
  #         jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
  #           "$app/resources/build_info.json" > build_info.json
  #         install -m444 build_info.json "$app/resources/build_info.json"
  #       done
  #     '';
  #   });
  # })
    telegram-desktop
    thunderbird
    #vesktop
  ];
}
