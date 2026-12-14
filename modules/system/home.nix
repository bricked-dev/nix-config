{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.profiles.system;
in {
  options.profiles.system = {
    enable = mkEnableOption "the system profile";
  };

  config = mkIf cfg.enable {
    programs.home-manager.enable = true;

    home = {
      stateVersion = "27.05";
      homeDirectory = mkDefault "/home/${config.home.username}";
    };
  };
}
