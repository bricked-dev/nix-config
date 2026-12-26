{
  inputs,
  lib,
  self,
  ...
}: let
  inherit (lib.modules) mkForce;
in {
  imports = [
    # inputs.disko.nixosModules.disko
    inputs.nixos-hardware.nixosModules.raspberry-pi-5
    # self.diskoConfigurations.tomato
    self.nixosModules.nix
    # self.nixosModules.tomato-hardware
    self.usersConfigurations.tomato
  ];

  # System
  networking.hostName = "tomato";
  services.xserver.xkb.layout = "us";

  system.stateVersion = "27.05";
  environment.etc."nixos".source = self.outPath;

  nix = {
    gc.automatic = true;
    settings.trusted-users = ["@wheel"];
  };

  hardware = {
    enableAllHardware = mkForce false;

    raspberry-pi.firmware = {
      enable = true;
      uboot.enable = true;
    };
  };

  boot = {
    initrd.systemd.tpm2.enable = false;
    loader.efi.canTouchEfiVariables = true;
    supportedFilesystems.zfs = false;
  };

  services.openssh = {
    enable = true;

    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = ["peanut"];
    };
  };
}
