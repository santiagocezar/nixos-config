{ pkgs, ... }:
{
  imports = [ ./generated/cachix.nix ];
  environment.systemPackages = with pkgs; [
    cachix
  ];
}
