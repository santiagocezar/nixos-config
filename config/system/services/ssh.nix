{ pkgs, ... }:

{
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
  };
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHvS8ODYEZFVoouLdbt+9NCTZcbqhyP9/VC3ef9tPYy6 santi@adachi00"
  ];
  # services.tailscale.enable = true;
  environment.systemPackages = [ pkgs.ghostty.terminfo ];
  services.fail2ban = {
    enable = true;
    ignoreIP = [
      "192.168.0.0/16"
    ];
  };
}
