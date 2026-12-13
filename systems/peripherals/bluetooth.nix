{
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
  hardware.bluetooth.input = {
    # re-enables support for the dualshock 3
    General = {
      ClassicBondedOnly = false;
    };
  };

  # allow bluetooth devices to wake from suspend
  # https://wiki.archlinux.org/title/Bluetooth#Wake_from_suspend
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", DRIVERS=="usb", \
      ATTR{bDeviceClass}=="e0", \
      ATTR{bDeviceProtocol}=="01", \
      ATTR{bDeviceSubClass}=="01", \
    ATTR{power/wakeup}="enabled"
  '';
}
