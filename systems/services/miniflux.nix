{ config, lib, ... }:

{
  services.miniflux = {
    enable = true;
    config = {
      BASE_URL = "https://reader.cez.ar";
      LISTEN_ADDR = "localhost:64649";
      ADMIN_USERNAME_FILE = "%d/admin-username";
      ADMIN_PASSWORD_FILE = "%d/admin-password";
    };
    adminCredentialsFile = "/dev/null";
  };

  systemd.services.miniflux.serviceConfig.LoadCredential = [
    "admin-username:${config.sops.secrets.miniflux-username.path}"
    "admin-password:${config.sops.secrets.miniflux-password.path}"
  ];

  sops.secrets.miniflux-username = { };
  sops.secrets.miniflux-password = { };

  services.caddy = {
    enable = lib.mkDefault true;
    virtualHosts."reader.cez.ar".extraConfig = ''
      route {
        reverse_proxy :64649
      }
    '';
  };
}
