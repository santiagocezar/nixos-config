{ sources, ... }:
{
  _all.nixos = {
    imports = [
      "${sources.sops-nix}/modules/sops"
    ];

    sops.defaultSopsFile = ./secrets.yaml;
  };
  _srv.nixos = {
    sops.age.keyFile = "/var/lib/sops-nix/key.txt";
  };
  _pc.nixos = {
    sops.age.keyFile = "/home/santi/.config/sops/age/keys.txt";
  };
  e123.nixos =
    { lib, ... }:
    {
      sops.age.keyFile = lib.mkForce "/home/santi/.config/sops/age/keys.txt";

      fileSystems."/home".neededForBoot = true;

      sops.secrets."aria2-rpc-token.txt" = {
        mode = "0440";
        group = "aria2";
      };
      sops.secrets."dns-token" = {
        mode = "0440";
        group = "inadyn";
      };
      sops.secrets."syncthing-password" = {
        mode = "0440";
        group = "syncthing";
      };
      sops.secrets."ms-token" = {
        mode = "0440";
        group = "syncthing";
      };
      sops.secrets."ssh-key" = {
        mode = "0400";
      };
      sops.secrets."ssh-pub" = {
        mode = "0400";
      };
    };
}
