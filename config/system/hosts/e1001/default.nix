{ pkgs, ... }:

{
  imports = [
    ./hardware.nix

    ../../workstation/extra/power-management.nix
  ];

  boot.extraModprobeConfig = ''
    options rtl8723be ips=0 fwlps=0 # stable wifi hopefully
  '';
  services.logind.lidSwitch = "ignore";
  # enableHybridCodec override in nixpkgs.nix
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-vaapi-driver # previously vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
      intel-compute-runtime # OpenCL filter support (hardware tonemapping and subtitle burn-in)
      intel-media-sdk # QSV up to 11th gen
    ];
  };
}
