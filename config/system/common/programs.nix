{ sources, pkgs, ... }:

{
  imports = [
    "${sources.nix-index-database}/nixos-module.nix"
  ];

  programs.nix-index-database.comma.enable = true;

  environment.systemPackages = with pkgs; [
    file
    gh
    git
    htop
    jq
    just
    fzf # required for just --choose
    lon
    micro
    ncdu
    neofetch
    nh
    nix-output-monitor
    p7zip
    ripgrep
    sops
    unrar
    usbutils
  ];
}
