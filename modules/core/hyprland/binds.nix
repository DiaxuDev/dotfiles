{ lib, ... }:
let
  inherit (lib) range foldl';
in
{
  cfg.hyprland.binds = {
    "SUPER + RETURN" = ''hl.dsp.exec_raw("kitty")'';
    "SUPER + E" = ''hl.dsp.exec_raw("thunar")'';

    "SUPER + Q" = "hl.dsp.window.close()";

    "SUPER + LEFT" = ''hl.dsp.focus({ direction = "left" })'';
    "SUPER + RIGHT" = ''hl.dsp.focus({ direction = "right" })'';
    "SUPER + UP" = ''hl.dsp.focus({ direction = "up" })'';
    "SUPER + DOWN" = ''hl.dsp.focus({ direction = "down" })'';

    "SUPER + mouse:272" = {
      exec = "hl.dsp.window.drag()";
      flags = {
        mouse = true;
      };
    };
    "SUPER + mouse:273" = {
      exec = "hl.dsp.window.resize()";
      flags = {
        mouse = true;
      };
    };

    "SUPER + mouse_down" = ''hl.dsp.focus({ workspace = "e+1" })'';
    "SUPER + mouse_up" = ''hl.dsp.focus({ workspace = "e-1" })'';
  }
  // foldl' (
    acc: i:
    let
      key = toString (if i == 10 then 0 else i);
      workspace = toString i;
    in
    acc
    // {
      "SUPER + ${key}" = "hl.dsp.focus({ workspace = ${workspace} })";
      "SUPER + SHIFT + ${key}" = "hl.dsp.window.move({ workspace = ${workspace} })";
    }
  ) { } (range 1 10);
}
