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
  inherit (pkgs) runCommand;
  inherit (self.lib.options) enabledOption;

  cfg = config.programs.cade;

  nushellHook = runCommand "cade-hook" {} ''
    mkdir --parents "$out/share/nushell/vendor/autoload"
    ${lib.getExe cfg.package} hook nushell > "$out/share/nushell/vendor/autoload/cade-hook.nu"
  '';
in {
  imports = [inputs.cade.nixosModules.default];

  options.programs.cade = {
    enableNushellIntegration = mkEnableOption "Nushell integration" // enabledOption;
  };

  config = mkIf cfg.enable {
    programs.nushell.autoloads = mkIf cfg.enableNushellIntegration [nushellHook];
  };
}
