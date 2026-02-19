{
  imports = [
    ./disko.nix
    ./hardware.nix

    ../../bootloader/grub.nix

    ../../common

    ../../peripherals/network/network-manager.nix

    ../../services/microbin.nix
    ../../services/podman.nix

    ../../users/santi.nix

    /home/santi/src/work/peon-project/peon-nix/nixos-module.nix
  ];

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
