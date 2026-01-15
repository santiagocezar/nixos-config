{ sources, ... }:
{
  _all.nixos =
    let
      nix-index-database = import "${sources.nix-index-database}/nixos-module.nix";
    in
    { pkgs, ... }:
    {
      imports = [
        nix-index-database
      ];
      programs.nix-index-database.comma.enable = true;

      environment.systemPackages = with pkgs; [
        file
        gh
        git
        htop
        jq
        just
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
    };
}
