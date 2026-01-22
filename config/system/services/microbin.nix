{ config, lib, ... }:
{
  services.caddy = {
    enable = lib.mkDefault true;
    virtualHosts."go.cez.ar".extraConfig = ''
      route {
        encode gzip

        reverse_proxy :${config.services.microbin.settings.MICROBIN_PORT}
      }
    '';
  };

  services.microbin = {
    enable = true;
    passwordFile = config.sops.secrets.microbin-dotenv.path;
  };
  sops.secrets.microbin-dotenv = { };
}
