{ sources, lib, ... }:
{
  imports = [
    "${sources.sops-nix}/modules/sops"
  ];

  sops.defaultSopsFile = ./secrets.yaml;
  sops.age.keyFile = lib.mkDefault "/var/lib/sops-nix/key.txt";
}
