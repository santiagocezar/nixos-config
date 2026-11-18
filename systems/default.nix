{ nixpkgs, ... }@sources:
let
  pkgs = import nixpkgs { };
  nixos = import "${nixpkgs}/nixos";

  selfPkgs = import ../packages pkgs;

  host =
    config:
    nixos {
      specialArgs = {
        inherit sources selfPkgs;
      };
      configuration = {
        imports = [
          common/.
          config
        ];
        system.stateVersion = "23.11";
      };
    };
in
{
  adachix00 = host ./adachix00.nix;
  eggcarrier = host ./eggcarrier.nix;
  e123 = host ./e123.nix;
}
