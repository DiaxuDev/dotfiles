{ config, pkgs, ... }:
{
  services.printing = {
    enable = true;
  };

  # prevent cups-browsed from hanging on shutdown, taken from fazzi
  systemd.services.cups-browsed.after = [ "cups.service" ];

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  services.udev.packages = [ pkgs.sane-airscan ];

  users.users.${config.cfg.meta.username}.extraGroups = [
    "scanner"
    "lp"
  ];

  environment.systemPackages = [ pkgs.kdePackages.skanpage ];
}
