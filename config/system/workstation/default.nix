{ pkgs, ... }:
{
  imports = [
    ./catppuccin.nix
    ./flatpak.nix
    ./fonts.nix
    ./plasma.nix
    ./plymouth.nix
    ./programs.nix
    ./fhs-compat.nix
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.graphics.enable = true;
}
