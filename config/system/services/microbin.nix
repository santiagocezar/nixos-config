{
  config,
  pkgs,
  lib,
  ...
}:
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
    package = pkgs.microbin.overrideAttrs (
      final: prev: {
        version = "2.1.0";

        src = pkgs.fetchFromGitHub {
          owner = "szabodanika";
          repo = "microbin";
          rev = "v${final.version}";
          hash = "sha256-8JmAJWu3wxeb4XgCmOG83d4fRmQsDl7rAuXhY5++wOo=";
        };

        cargoDeps = prev.cargoDeps.overrideAttrs (prev: {
          vendorStaging = prev.vendorStaging.overrideAttrs {
            inherit (final) src;

            outputHash = "sha256-AUlW1dWoVTp9qmRItfUeyTnT4CQcJU90Btjq2V/zwhE=";
          };
        });

        patches = [ ];
      }
    );
    settings = {
      MICROBIN_READONLY = true;
      MICROBIN_ETERNAL_PASTA = true;
      MICROBIN_ENABLE_READONLY = true;
      MICROBIN_HASH_IDS = true;
      MICROBIN_NO_LISTING = true;
    };
    enable = true;
    passwordFile = config.sops.secrets.microbin-dotenv.path;
  };
  sops.secrets.microbin-dotenv = { };
}
