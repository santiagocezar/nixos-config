{ pkgs, sources, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [
    "freeimage-unstable-2021-11-01"
  ];

  # https://jade.fyi/blog/pinning-nixos-with-npins/
  nixpkgs.flake.source = sources.nixpkgs;
  nixpkgs.overlays = [
    (import ../../../packages/overlay.nix)
  ];

  nix = {
    package = pkgs.lixPackageSets.latest.lix;
    settings = {
      # Enable flakes
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-public-keys = [ "e123:yqa6CRpymC7WLiD5pHVrEyqvhXQLSbxl4bOAdlA8/eY=" ];
      trusted-users = [ "@wheel" ];
    };

    registry.nixpkgs.to = {
      type = "path";
      path = sources.nixpkgs;
    };
  };
}
