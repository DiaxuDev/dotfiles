{
  config,
  lib,
  pkgs,
  ...
}:
let
  themePath = "${config.hj.xdg.config.directory}/rofi/menu.rasi";

  rofiCmd =
    mesg: cols:
    ''rofi -dmenu -mesg "${mesg}" -theme-str 'listview {columns: ${toString cols}; lines: 1;}' -theme ${themePath}'';

  callMenu = lib.callPackageWith (pkgs // { inherit rofiCmd; });

  power = callMenu ./power.nix { };
  screenshot = callMenu ./screenshot.nix { borderColor = config.cfg.meta.colors.hex.primary; };
  wallpapers = callMenu ./wallpapers.nix { };
in
{
  cfg.hyprland.binds = {
    "SUPER + ESCAPE" = ''hl.dsp.exec_raw("${lib.getExe power}")'';

    "PRINT" = ''hl.dsp.exec_raw("${lib.getExe screenshot} copy")'';
    "SHIFT + PRINT" = ''hl.dsp.exec_raw("${lib.getExe screenshot} edit")'';
  };

  hj.packages = [
    (pkgs.makeDesktopItem {
      name = "change-wallpaper";
      desktopName = "Change wallpaper";
      comment = "Open wallpaper picker";
      icon = "preferences-desktop-wallpaper";
      categories = [ "Settings" ];
      keywords = [
        "background"
        "wallpaper"
      ];
      exec = lib.getExe wallpapers;
    })
  ];
}
