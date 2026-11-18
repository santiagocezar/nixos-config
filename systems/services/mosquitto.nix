{
  services.mosquitto = {
    enable = true;
    listeners = [
      {
        acl = [ "pattern readwrite #" ];
        omitPasswordAuth = true;
        settings.allow_anonymous = true;
      }
      {
        acl = [ "pattern readwrite #" ];
        omitPasswordAuth = true;
        port = 8080;
        settings.allow_anonymous = true;
        settings.protocol = "websockets";
      }
    ];
  };

  networking.firewall.allowedTCPPorts = [ 1883 ];

}
