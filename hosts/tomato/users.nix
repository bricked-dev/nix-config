{
  users.users.peanut = {
    isNormalUser = true;
    extraGroups = ["wheel"];

    # Login
    initialHashedPassword = "$y$j9T$krQqCugBO84hNvqvMvDyu.$WVJtGKy3X9P1KVKu29zQEBuwiTPijsWk1dU5aQ20v2D";
    openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPYd2xBPpYGajsbWW4pyWndNZzCm6cbvgJ7fJkvS0ge"];
  };
}
