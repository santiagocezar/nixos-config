{
  _pc.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        libqalculate
        qalculate-qt
        scrcpy
        vlc
        syncthingtray
        qbittorrent

        # Development
        flatpak-builder
        ghostty
        bun
        pnpm
        nil
        nodejs
        python3
        uv
        zed-editor

        # Games
        gamescope
        mangohud

        # Utilities
        evtest
        kdePackages.partitionmanager
        mediawriter
        wl-clipboard
        xorg.xeyes
      ];

      programs.thunderbird.enable = true;
      programs.firefox.enable = true;
      programs.steam.enable = true;
      programs.direnv.enable = true;
      programs.nix-ld.enable = true;
      programs.kdeconnect.enable = true;
      hardware.graphics.enable32Bit = true;

      networking.firewall.allowedTCPPorts = [
        8010 # VLC
      ];
      # services.onedrive.enable = true;
    };
  _pc.home = {
    services.syncthing.enable = true;
  };
}
