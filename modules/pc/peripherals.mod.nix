{
  _pc.nixos =
    { pkgs, ... }:
    {
      hardware.bluetooth.enable = true; # enables support for Bluetooth
      hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
      hardware.bluetooth.input = {
        # re-enables support for the dualshock 3
        General = {
          ClassicBondedOnly = false;
        };
      };

      hardware.logitech.wireless.enable = true;
      hardware.logitech.wireless.enableGraphical = true;
      hardware.sane.enable = true;

      # Enable CUPS
      services.printing.enable = true;
      services.printing.drivers = [
        pkgs.epson-escpr
      ];

      services.pcscd.enable = true; # what the heck is a smartcard
    };

}
