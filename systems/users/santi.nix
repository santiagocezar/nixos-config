{ pkgs, ... }:
{
  users.users.santi = {
    isNormalUser = true;
    description = "Santi";
    extraGroups = [
      "networkmanager"
      "dialout"
      "wheel"
      "libvirtd"
      "media"
    ];
    initialPassword = "cambiar";
    shell = pkgs.nushell;
  };
}
