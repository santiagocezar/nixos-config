{ pkgs, ... }:

{
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
  };
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHvS8ODYEZFVoouLdbt+9NCTZcbqhyP9/VC3ef9tPYy6 santi@adachi00"
    "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBDk6Orgr7XsXY3kVkK/6A8ipOhfUBlH8NNn4V6ry2Ixt6ez9G9Be+UhgkW13SUb12FY1Kv0J60dT5G0ncSJyUEk="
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
