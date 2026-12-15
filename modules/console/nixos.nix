{
  config,
  inputs,
  lib,
  pkgs,
  self,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;
  inherit (pkgs.stdenv.hostPlatform) system;

  diskoPkgs = inputs.disko.packages.${system};
  selfPkgs = self.packages.${system};

  cfg = config.profiles.console;
in {
  imports = [
    self.nixosModules.cade
    self.nixosModules.rust
  ];

  options.profiles.console = {
    enable = mkEnableOption "the console profile";
  };

  config = mkIf cfg.enable {
    console.useXkbConfig = true;
    programs.nushell.enable = true;
    users.defaultUserShell = selfPkgs.nushell-login;

    # Programs
    programs.cade.enable = true;
    programs.rust.enable = true;

    environment.systemPackages = [
      diskoPkgs.disko
      selfPkgs.inshellah
      pkgs.alejandra
      pkgs.bacon
      pkgs.cargo-edit
      pkgs.cargo-flamegraph
      pkgs.gcc
      pkgs.git
      pkgs.home-manager
      pkgs.nh
      pkgs.nurl
      pkgs.pigz
      pkgs.python3
      pkgs.ripgrep
      pkgs.rom
      pkgs.uv
    ];
  };
}
