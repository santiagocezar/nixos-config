{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.services.shlink;
  package = pkgs.callPackage ./package.nix { };
  startScript = pkgs.writeShellApplication {
    name = "start-shlink-roadrunner";
    text = ''
      env
      rr serve \
        -c ${package}/share/php/shlink/config/roadrunner/.rr.yml
        # \
        # -o=logs.output="$LOGS_DIRECTORY/shlink.log" \
        # -o=logs.channels.http.output="$LOGS_DIRECTORY/shlink.log" \
        # -o=logs.channels.server.output="$LOGS_DIRECTORY/shlink.log"
    '';
    runtimeInputs = with pkgs; [
      php
      roadrunner
    ];
  };
in
{
  options.services.shlink = {
    enable = lib.mkEnableOption "The definitive self-hosted URL shortener";

    # package = lib.mkPackageOption pkgs "shlink" {
    #   default = ;
    # };

    settings = lib.mkOption {
      type = lib.types.submodule {
        freeformType =
          with lib.types;
          attrsOf (oneOf [
            bool
            int
            str
          ]);
      };
      default = { };
      example = {
        MICROBIN_PORT = 8080;
        MICROBIN_HIDE_LOGO = false;
      };
      description = ''
        https://shlink.io/documentation/environment-variables/#database
      '';
    };

    envFile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      example = "/run/secrets/shlink.env";
      description = ''
        https://shlink.io/documentation/environment-variables/#database
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    services.shlink.settings = {
      DB_DRIVER = "maria";
      DB_UNIX_SOCKET = "/var/run/mysqld/mysqld.sock";
      DB_NAME = "shlink";
      DB_USER = "shlink";
      DB_HOST = "localhost";

      SHLINK_RUNTIME = "rr";
      # otherwise it'd write  to the nix/store
      # https://github.com/shlinkio/shlink/blob/9edceab3c4dfcd9f953b33c6e38c904c1f8a92df/config/autoload/logger.global.php#L38
      PORT = "7454";
    };

    services.mysql = {
      enable = lib.mkDefault true;
      package = lib.mkDefault pkgs.mariadb;
    };

    services.caddy = {
      enable = lib.mkDefault true;
      virtualHosts."go.cez.ar".extraConfig = ''
        encode gzip

        reverse_proxy :${cfg.settings.PORT}
      '';
    };
    # users.users.shlink = {
    #   isSystemUser = true;
    #   group = "shlink";
    # };
    users.groups.shlink = { };
    systemd.services.shlink = {
      after = [ "mysql.service" ];
      wantedBy = [ "multi-user.target" ];
      environment = lib.mapAttrs (
        _: v: if lib.isBool v then lib.boolToString v else toString v
      ) cfg.settings;
      serviceConfig = {
        User = "shlink";
        DevicePolicy = "closed";
        # DynamicUser = true;
        EnvironmentFile = lib.optional (cfg.envFile != null) cfg.envFile;
        ExecStart = "${startScript}/bin/start-shlink-roadrunner";
        LockPersonality = true;
        PrivateDevices = true;
        PrivateUsers = true;
        ProtectClock = true;
        ProtectControlGroups = true;
        ProtectHostname = true;
        ProtectKernelLogs = true;
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        # ReadWritePaths = cfg.dataDir;
        ReadWritePaths = "/var/run/mysqld/";
        RestrictAddressFamilies = [
          "AF_UNIX"
          "AF_INET"
          "AF_INET6"
        ];
        RestrictNamespaces = true;
        RestrictRealtime = true;
        StateDirectory = "shlink";
        SystemCallArchitectures = [ "native" ];
        SystemCallFilter = [ "@system-service" ];
        WorkingDirectory = "%S/shlink";
        LogsDirectory = "shlink";
      };
    };
  };
}
