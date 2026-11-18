{
  users.users.defoko = {
    isNormalUser = true;
    description = "Defoko";
    extraGroups = [
      "networkmanager"
      "dialout"
      "media"
    ];

    initialPassword = "cambiar";
  };

  services.displayManager.autoLogin = {
    # enable = true;
    user = "defoko";
  };
  services.displayManager.defaultSession = "plasma-bigscreen-wayland";
}
