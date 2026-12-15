{
  inputs,
  pkgs,
  self,
  ...
}: {
  imports = [
    inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
    self.diskoConfigurations.carrot
    self.nixosModules.broccoli-hardware
    self.nixosModules.console
    self.nixosModules.desktop
    self.nixosModules.gaming
    self.nixosModules.stylix
    self.nixosModules.system
    self.usersConfigurations.broccoli
  ];

  profiles.console.enable = true;
  profiles.desktop.enable = true;
  profiles.gaming.enable = true;
  profiles.system.enable = true;
  stylix.enable = true;

  networking.hostName = "broccoli";
  nixpkgs.config.allowUnfree = true;
  services.xserver.xkb.layout = "us";

  environment.systemPackages = [pkgs.geteduroam];

  boot.binfmt.emulatedSystems = ["aarch64-linux"];
}
