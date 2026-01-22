{
  imports = [
    ./hardware.nix

    ../../bootloader/secure-systemd-boot.nix

    ../../common

    ../../peripherals/network/mdns.nix
    ../../peripherals/network/network-manager.nix
    ../../peripherals/network/resolved.nix

    ../../peripherals/bluetooth.nix
    ../../peripherals/logitech.nix
    ../../peripherals/printers.nix

    ../../services/podman.nix

    ../../users/santi.nix

    ../../workstation
    ../../workstation/extras/windows-shortcut.nix
  ];

  networking.hostName = "adachix00";

  sops.age.keyFile = "/home/santi/.config/sops/age/keys.txt";
}
