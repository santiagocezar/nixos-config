{ pkgs, ... }:
{
  hardware.sane.enable = true;

  # Enable CUPS
  services.printing.enable = true;
  services.printing.drivers = [
    pkgs.epson-escpr
  ];

  services.samba = {
    package = pkgs.sambaFull;
    enable = true; # for windows printers!
    openFirewall = true;
  };

  users.users.santi.extraGroups = [ "samba" ];

  services.pcscd.enable = true; # what the heck is a smartcard
}
