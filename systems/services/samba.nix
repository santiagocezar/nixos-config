{ config, pkgs, ... }:
{
  services.samba = {
    usershares.enable = true;
    enable = true;
    openFirewall = true;
  };

  # To be discoverable with windows
  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };

  users.users.santi.extraGroups = [ "samba" ];
}
