{
  lib,
  lib',
  pkgs,
  config,
  ...
}:
{
  hj = {
    packages = [ pkgs.swayosd ];

    xdg.config.files."swayosd/config.toml" = {
      generator = (pkgs.formats.toml { }).generate "config.toml";
      value = {
        server.show_percentage = true;
      };
    };

    systemd.services.swayosd = lib'.mkGraphicalService {
      description = "SwayOSD daemon";
      serviceConfig = {
        Type = "simple";
        Restart = "always";
        ExecStart = lib.getExe' pkgs.swayosd "swayosd-server";
      };
    };

  };

  cfg.hyprland.binds = {
    "XF86AudioRaiseVolume" = {
      exec = ''hl.dsp.exec_raw("swayosd-client --output-volume raise")'';
      flags = {
        repeating = true;
      };
    };
    "XF86AudioLowerVolume" = {
      exec = ''hl.dsp.exec_raw("swayosd-client --output-volume lower")'';
      flags = {
        repeating = true;
      };
    };
    "XF86AudioMute" = ''hl.dsp.exec_raw("swayosd-client --output-volume mute-toggle")'';
    "XF86AudioPlay" = ''hl.dsp.exec_raw("swayosd-client --playerctl play-pause")'';
  }
  // lib.optionalAttrs config.cfg.meta.isLaptop {
    "XF86AudioMicMute" = ''hl.dsp.exec_raw("swayosd-client --input-volume mute-toggle")'';
    "XF86MonBrightnessUp" = ''hl.dsp.exec_raw("swayosd-client --brightness +10")'';
    "XF86MonBrightnessDown" = ''hl.dsp.exec_raw("swayosd-client --brightness -10")'';
  };
}
