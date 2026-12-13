{ pkgs, selfPkgs, ... }:

{
  services.clamav.daemon.enable = true;
  services.clamav.updater.enable = true;
  environment.systemPackages = with pkgs; [
    clamav
    libqalculate
    qalculate-qt
    scrcpy
    vlc
    syncthingtray
    qbittorrent
    blender
    kdePackages.kdenlive

    # Development
    flatpak-builder
    ghostty
    pnpm
    nil
    nodejs
    python3
    uv
    zed-editor
    gnumake
	jujutsu

    # Education
    selfPkgs.pseint
    (octaveFull.withPackages (
      ps: with ps; [
        symbolic
        control
      ]
    ))

    # Games
    gamescope
    mangohud
    tetrio-desktop

    # Utilities
    evtest
    kdePackages.partitionmanager
    kdePackages.krfb
    mediawriter
    wl-clipboard
    xeyes

    # esp-idf

    xz
    zlib
    libxml2_13
    # python3
    libudev-zero
    # stdenv.cc.cc
  ];

  programs.thunderbird.enable = true;
  programs.firefox.enable = true;
  programs.steam.enable = true;
  programs.direnv.enable = true;
  programs.kdeconnect.enable = true;
  hardware.graphics.enable32Bit = true;
  programs.wireshark = {
    enable = true;
    usbmon.enable = true;
    package = pkgs.wireshark;
  };

  users.users.santi.extraGroups = [
    "wireshark"
  ];

  networking.firewall.allowedTCPPorts = [
    8010 # VLC
  ];
  # services.onedrive.enable = true;
}
