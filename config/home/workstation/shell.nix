{
  programs.home-manager.enable = true;
  programs.nushell = {
    enable = true;
    extraConfig = ''
      $env.PNPM_HOME = "/home/santi/.local/share/pnpm"
      $env.PATH ++= [ "/home/santi/.bun/bin" "/home/santi/.cargo/bin" $env.PNPM_HOME ]
      $env.config = {
        show_banner: false
        keybindings: [
          {
            name: jump_left
            modifier: CONTROL
            keycode: left
            mode: emacs
            event: [
              { edit: movewordleft }
            ]
          }
          {
            name: jump_right
            modifier: CONTROL
            keycode: right
            mode: emacs
            event: [
              { edit: movewordright }
            ]
          }
          {
            name: backspace_word
            modifier: CONTROL
            keycode: char_h
            mode: emacs
            event: [
              { edit: backspaceword }
            ]
          }
          {
            name: delete_word
            modifier: CONTROL
            keycode: delete
            mode: emacs
            event: [
              { edit: deleteword }
            ]
          }
        ]
      }
    '';
    shellAliases = {
      zed = "zeditor";
    };

  };
  programs.carapace.enable = true;
  programs.carapace.enableNushellIntegration = true;
  programs.zoxide.enable = true;
  programs.direnv.enable = true;
  programs.navi.enable = true;
}
