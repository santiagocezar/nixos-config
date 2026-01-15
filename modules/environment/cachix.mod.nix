{
  _pc.nixos =
    { pkgs, ... }:
    {
      imports = [ ./gen/cachix.nix ];
      environment.systemPackages = with pkgs; [
        cachix
      ];
    };
}
