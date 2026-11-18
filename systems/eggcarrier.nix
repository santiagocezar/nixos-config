{ pkgs, ... }:

{
  imports = [
    hardware/eggcarrier-disko.nix
    hardware/eggcarrier.nix

    bootloader/grub.nix

    peripherals/network/network-manager.nix

    services/podman.nix
    # services/plausible.nix
    services/vikunja.nix
    services/freshrss.nix

    users/santi.nix
    users/javier.nix

    /home/santi/src/work/peon-project/peon-nix/nixos-module.nix
  ];

  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  services.postgresql = {
    enable = true;
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
    '';
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
