{ pkgs, ... }:
{
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans

      montserrat
      dejavu_fonts
      fira-code
      adwaita-fonts
      material-symbols
    ];
  };
}
