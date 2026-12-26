{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.profiles.gaming;
in {
  options.profiles.gaming = {
    enable = mkEnableOption "the gaming profile";
  };

  config = mkIf cfg.enable {
    programs.steam.enable = true;

    programs.gamemode = {
      enable = true;

      settings = {
        general.renice = 10;

        custom = {
          start = "${getExe pkgs.libnotify} \"GameMode started\"";
          end = "${getExe pkgs.libnotify} \"GameMode ended\"";
        };
      };
    };

    environment.systemPackages = [
      pkgs.azahar
      pkgs.cemu
      pkgs.dolphin-emu
      pkgs.eden
      pkgs.retroarch-full
    ];
  };
}
