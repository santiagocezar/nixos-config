{ pkgs, ... }:
{
  services.httpd.enable = true;
  services.httpd.virtualHosts = {
    localhost = {
      documentRoot = "/var/www/html";
    };
  };
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  services.postgresql = {
    enable = true;
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
    '';
  };

}
