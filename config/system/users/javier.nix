{ pkgs, ... }:
{
  users.users.javier = {
    isNormalUser = true;
    description = "Javier";
    extraGroups = [
      "networkmanager"
    ];
    initialPassword = "cambiar";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHJIRkeniMbbzrRp4hNSpjbvU2WaaupI1NIgkNM1z14s javiercezar@gmail.com"
    ];
    shell = pkgs.nushell;
  };

  networking.firewall.allowedTCPPorts = [
    5000
  ];
}
