{ sources, pkgs, ... }:

{
  imports = [
    "${sources.nix-index-database}/nixos-module.nix"
  ];

  programs.nix-index-database.comma.enable = true;
  programs.neovim.enable = true;

  environment.systemPackages = with pkgs; [
    file
    gh
    git
    htop
    jq
    fd
    bat
    just
    fzf # required for just --choose
    nixtamal
    micro
    ncdu
    fastfetch
    nh
    nix-output-monitor
    p7zip
    ripgrep
    sops
    unrar
    usbutils
    tree-sitter # for nvim
    zellij
  ];
}
