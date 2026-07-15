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
    ../../services/samba.nix
    ../../services/apache.nix

    ../../users/santi.nix

    ../../workstation
    ../../workstation/extras/windows-shortcut.nix
    ../../workstation/extras/xppen.nix
  ];

  networking.hostName = "adachix00";
  services.tailscale.enable = true;

  boot.kernelParams = [
    "rtw88_pci.disable_msi=Y"
    "rtw88_pci.disable_aspm=Y"
    "rtw88_core.disable_lps_deep=Y"
  ];

  sops.age.keyFile = "/home/santi/.config/sops/age/keys.txt";
}
