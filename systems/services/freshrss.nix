{ config, ... }:

{
  services.freshrss = {
    enable = true;
    webserver = "caddy";
    virtualHost = "reader.cez.ar";
    baseUrl = "https://reader.cez.ar";
    passwordFile = config.sops.secrets.freshrss.path;
  };
  sops.secrets.freshrss = {
    mode = "0440";
    owner = config.services.freshrss.user;
  };
}
