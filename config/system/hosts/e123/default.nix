{ config, pkgs, ... }:
{
  networking.hostName = "e123";

  sops.age.keyFile = "/home/santi/.config/sops/age/keys.txt";

  fileSystems."/home".neededForBoot = true;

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
