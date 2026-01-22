let
  sources = import ./lon.nix;
  pkgs = import sources.nixpkgs { };
in
(import ./config) {
  inherit pkgs sources;
}
