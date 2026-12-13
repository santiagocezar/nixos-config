{ config, pkgs, ... }:
{
  imports = [
    hardware/e123.nix

    bootloader/secure-systemd-boot.nix

    workstation/flatpak.nix

    media/.

    peripherals/network/mdns.nix
    peripherals/network/network-manager.nix
    peripherals/network/resolved.nix

    peripherals/bluetooth.nix

    services/podman.nix

    users/santi.nix
    users/javier.nix
  ];

  networking.hostName = "e123";
  networking.firewall.enable = false;

  services.tailscale.enable = true;
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
    "net.ipv6.conf.all.forwarding" = 1;
  };

  fileSystems."/home".neededForBoot = true;

  sops.age.keyFile = "/home/santi/.config/sops/age/keys.txt";

  boot.lanzaboote.pkiBundle = "/etc/secureboot";

  boot.extraModulePackages = [ config.boot.kernelPackages.ddcci-driver ];
  boot.kernelModules = [
    "i2c-dev"
    "ddcci_backlight"
    "v4l2loopback"
  ];
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver # LIBVA_DRIVER_NAME=iHD
      intel-vaapi-driver # LIBVA_DRIVER_NAME=i965 (older but works better for Firefox/Chromium)
      libvdpau-va-gl
    ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  }; # Force intel-media-driver

  nixpkgs.overlays = [
    (final: prev: {
      intel-vaapi-driver = prev.intel-vaapi-driver.override { enableHybridCodec = true; };
    })
  ];

}
