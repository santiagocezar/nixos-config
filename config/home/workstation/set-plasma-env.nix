{ config, ... }:
{
  home.sessionVariables = {
    EDITOR = "kwrite";
  };


  home.file."${config.xdg.configHome}/plasma-workspace/env/hm.sh".text = ''
    source ${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh
  '';
};
