{ config, ... }:
{
  services.inadyn = {
    enable = true;
    settings.provider."cloudflare.com" = {
      username = "cez.ar";
      include = config.sops.secrets.dns-token.path;
      hostname = [
        "e123.cez.ar"
        "public.cez.ar"
      ];
      # proxied = true;
    };
  };

  sops.secrets."dns-token" = {
    mode = "0440";
    group = "inadyn";
  };
}
