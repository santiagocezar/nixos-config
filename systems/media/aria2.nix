{ config, pkgs, ... }:

{
  users.groups = {
    media.members = [
      "aria2"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/media      0775 media media"
    "d /var/lib/downloads  0775 media media"
  ];

  services.caddy = {
    enable = true;
    package = pkgs.caddy.withPlugins {
      plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
      hash = "sha256-dQvk6ezY6TQ1J7PjhCXnThF/SqVgPwBO8/RXzHCY+js=";
    };
    globalConfig = ''
      acme_dns cloudflare {$APIKEY}
    '';
    virtualHosts."e123.ts.cez.ar".extraConfig = ''
      handle_path /aria2/* {
        root * "${
          pkgs.fetchzip {
            hash = "sha256-pBZCHAHXJBHZk765qrxcI3UtUg9NkzzmaBOFwD+mrjk=";
            url = "https://github.com/mayswind/AriaNg/releases/download/1.3.14/AriaNg-1.3.14.zip";
            stripRoot = false;
          }
        }"
        file_server browse
      }

      reverse_proxy /jsonrpc :6800 {
        header_down X-Real-IP {http.request.remote}
      }
    '';
  };

  sops.secrets = {
    "aria2-rpc-token.txt" = {
      mode = "0440";
      group = "aria2";
    };
    cloudflare-api-key = { };
  };

  sops.templates."caddy.env".content = ''
    APIKEY=${config.sops.placeholder.cloudflare-api-key}
  '';

  systemd.services.caddy.serviceConfig.EnvironmentFile = [ config.sops.templates."caddy.env".path ];

  services.aria2 = {
    enable = true;
    rpcSecretFile = "/run/secrets/aria2-rpc-token.txt";
    serviceUMask = "0002";
    settings.dir = "/var/lib/downloads";
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
