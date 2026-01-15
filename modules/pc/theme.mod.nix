{
  _pc.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (pkgs.catppuccin-kde.override {
          flavour = [ "mocha" ];
          accents = [
            "lavender"
            "blue"
            "sapphire"
            "sky"
            "teal"
          ];
        })
      ];

      # Enable GTK theming for Wayland apps on KDE
      programs.dconf.enable = true;
    };
}
