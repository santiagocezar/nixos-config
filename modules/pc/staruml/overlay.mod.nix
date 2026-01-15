{
  _all.nixos = {
    nixpkgs.overlays = [
      (final: prev: {
        staruml = final.callPackage ./staruml.nix { };
      })
    ];
  };
}
