{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkIf;
  cfg = config.programs.flake-edit;
in {
  config = mkIf cfg.enable {
    programs.flake-edit = {
      settings = {
        follow = {
          aliases.nixpkgs = ["nixpkgs-lib"];
          transitive_min = 2;
        };
      };
    };
  };
}
