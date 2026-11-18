{ nixpkgs, home-manager, ... }@sources:
let
  pkgs = import nixpkgs { };
  hm = import sources.home-manager { inherit pkgs; };
in

hm.lib.homeManagerConfiguration {
  inherit pkgs;
  modules = [
    common/path.nix
    workstation/.
    {
      home.username = "santi";
      home.homeDirectory = "/home/santi";
      home.stateVersion = "23.11";
    }
  ];
}
