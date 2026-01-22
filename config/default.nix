{ pkgs, sources }:

let
  inherit (sources) nixpkgs;
  eval = import "${nixpkgs}/nixos/lib/eval-config.nix";
  home-manager = import sources.home-manager { inherit pkgs; };
  host =
    host:
    eval {
      system = builtins.currentSystem;
      specialArgs = { inherit sources; };
      modules = [
        ./system/hosts/${host}
        {
          system.stateVersion = "23.11";
        }
      ];
    };
in
{
  nixos = {
    adachix00 = host "adachix00";
    eggcarrier = host "eggcarrier";
  };

  home = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { };
    modules = [
      ./home/common
      ./home/workstation
      {
        home.username = "santi";
        home.homeDirectory = "/home/santi";
        home.stateVersion = "23.11";
      }
    ];
  };
}
