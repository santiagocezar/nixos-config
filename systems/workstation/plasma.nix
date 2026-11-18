{ pkgs, ... }:
{
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  environment.variables = {
    GTK_IM_MODULE = "simple";
  };

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "latam";
    variant = "";
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      kdePackages.xdg-desktop-portal-kde
    ];
  };

  environment.systemPackages = with pkgs; [
    gnupg
    kdePackages.qrca
    kdePackages.oxygen
    kdePackages.oxygen-icons
    kdePackages.oxygen-sounds
    kdePackages.plasma-vault
    # (kdePackages.spectacle.override {
    #   tesseractLanguages = [
    #     "equ"
    #     "eng"
    #     "spa"
    #     "por"
    #     "jpn"
    #     "osd"
    #   ];
    # })
  ];

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.lib.mkForce pkgs.pinentry-qt;
    enableSSHSupport = true;
  };

  # Enable sound with pipewire.

  services.pulseaudio.enable = false;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  security.polkit.enable = true;

  # Use GNOME keyring on Niri
  # services.gnome.gnome-keyring.enable = true;
  # security.pam.services.sddm.enableGnomeKeyring = true;
}
