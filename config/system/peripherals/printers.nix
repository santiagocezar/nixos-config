{ pkgs, ... }:
{
  hardware.sane.enable = true;

  # Enable CUPS
  services.printing.enable = true;
  services.printing.drivers = [
    pkgs.epson-escpr
  ];

  services.samba = {
    # FIXME: not using sambaFull until https://github.com/nixos/nixpkgs/issues/493884 is fixed
    package = pkgs.samba;
    enable = true; # for windows printers!
    openFirewall = true;
  };

  services.printing.browsed.enable = false;

  users.users.santi.extraGroups = [ "samba" ];

  services.pcscd.enable = true; # what the heck is a smartcard
}
