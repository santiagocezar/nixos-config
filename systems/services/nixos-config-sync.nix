{
  _srv.nixos =
    { config, pkgs, ... }:
    let
      configDir = "/etc/nixos";
      hostname = config.networking.hostName;
      syncService = config.systemd.services.nixos-rebuild-after-push.name;
    in
    {
      security.sudo.extraRules = [
        {
          commands = [
            {
              command = "/run/current-system/sw/bin/systemctl start ${syncService}";
              options = [ "NOPASSWD" ];
            }
          ];
          groups = [ "wheel" ];
        }
      ];

      systemd.services.nixos-rebuild-after-push = {
        description = "Sync NixOS config";
        wants = [ "network-online.target" ];
        path = [
          config.nix.package.out
          config.system.build.nixos-rebuild
        ];
        serviceConfig = {
          Type = "oneshot";
          ExecStart = pkgs.writeShellScript "nixos-config-sync.sh" ''
            set -eux

            nixos-rebuild switch -f ${configDir} -A nixos.${hostname} --show-trace
          '';
        };
      };
    };
}
