{
  # my main PC, this is a laptop.
  adachix00.system = "x86_64-linux";
  adachix00.nixos =
    { pkgs, ... }:
    {
      imports = [ ./generated/adachix00_hardware.nix ];

      boot.kernelPackages = pkgs.linuxPackages_latest;

      hardware.graphics.enable = true;

      powerManagement.powertop.enable = true;
      services.tuned.enable = true;
    };

  eggcarrier.system = "x86_64-linux";
  eggcarrier.nixos =
    { pkgs, ... }:
    {
      imports = [ ./generated/eggcarrier_hardware.nix ];
    };

  # ex-main PC, this one's a desktop though, and was reporpused as a home server. not doing much with it yet though.
  e123.system = "x86_64-linux";
  e123.nixos =
    { config, pkgs, ... }:
    {
      imports = [ ./generated/e123_hardware.nix ];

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

      hardware.opentabletdriver.enable = true;
    };

  # the previous laptop I was using, quite weak so it had to depend on E123 for the heavy stuff.
  e102.system = "x86_64-linux";
  e102.nixos =
    { pkgs, ... }:
    {
      imports = [ ./generated/e102_hardware.nix ];

      boot.kernelPackages = pkgs.linuxPackages_latest;

      services.power-profiles-daemon.enable = false;
      services.tlp.enable = true;

      # Turn media keys into text cursor movement keys
      services.udev.extraHwdb = ''
        evdev:input:b0011v0001p0001*
         KEYBOARD_KEY_90=home
         KEYBOARD_KEY_a2=pageup
         KEYBOARD_KEY_a4=pagedown
         KEYBOARD_KEY_99=end
      '';
    };

  # la compu del gobierno :(
  e1001.system = "x86_64-linux";
  e1001.nixos =
    { pkgs, ... }:
    {
      imports = [ ./generated/e1001_hardware.nix ];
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
    };
}
