let
  sources = import ./lon.nix;
  pkgs = import sources.nixpkgs { };
  nixos-anywhere = pkgs.callPackage "${sources.nixos-anywhere}/src/default.nix" { };
in
pkgs.mkShell {
  buildInputs = [
    nixos-anywhere
  ];
}
