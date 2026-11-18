{
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
  hardware.bluetooth.input = {
    # re-enables support for the dualshock 3
    General = {
      ClassicBondedOnly = false;
    };
  };
}
