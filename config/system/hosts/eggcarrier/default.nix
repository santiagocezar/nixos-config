{
  imports = [
    ./disko.nix
    ./hardware.nix

    ../../bootloader/grub.nix

    ../../common

    ../../peripherals/network/network-manager.nix

    ../../services/podman.nix
    # ../../services/plausible.nix
    ../../services/vikunja.nix

    ../../users/santi.nix
    ../../users/javier.nix

    /home/santi/src/work/peon-project/peon-nix/nixos-module.nix
  ];

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
