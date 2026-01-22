{ pkgs, ... }:

{
  users.groups = {
    media.members = [
      "jellyfin"
      "aria2"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/media      0775 jellyfin media"
    "d /var/lib/downloads  0775 root     media"
  ];

  services.caddy = {
    enable = true;
    virtualHosts."e123.cez.ar".extraConfig = ''
      handle_path /aria2/* {
        root * "${pkgs.ariang}/share/ariang"
        file_server browse
      }

      reverse_proxy /jsonrpc :6800 {
        header_down X-Real-IP {http.request.remote}
      }

      handle_path /mqtt {
        reverse_proxy :8080
      }
    '';
  };

  services.aria2 = {
    enable = true;
    rpcSecretFile = "/run/secrets/aria2-rpc-token.txt";
    serviceUMask = "0002";
    settings.dir = "/var/lib/downloads";
  };

  sops.secrets."aria2-rpc-token.txt" = {
    mode = "0440";
    group = "aria2";
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
