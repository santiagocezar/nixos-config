{ pkgs, ... }:
{
  hardware.sane.enable = true;

  # Enable CUPS
  services.printing.enable = true;
  services.printing.drivers = [
    pkgs.epson-escpr
  ];

  services.pcscd.enable = true; # what the heck is a smartcard
}
