{
  users.users = {
    bricked = {
      isNormalUser = true;
      description = "Bricked";
      extraGroups = ["networkmanager" "wheel" "kvm"];
    };

    personal = {
      isNormalUser = true;
      description = "Personal";
      extraGroups = ["networkmanager" "wheel"];
    };

    gaming = {
      isNormalUser = true;
      description = "Gaming";
      extraGroups = ["gamemode" "networkmanager" "wheel"];
    };
  };
}
