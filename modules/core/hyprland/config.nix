{ lib, config, ... }:
let
  inherit (lib) mapAttrsRecursive mkDefault;
  inherit (config.cfg.meta.colors) hex;
in
{
  cfg.hyprland.config = mapAttrsRecursive (_: mkDefault) {
    general = {
      gaps_in = 0;
      gaps_out = 0;
      border_size = 1;
      col = {
        inactive_border = hex.bg3;
        active_border = hex.primary;
      };
    };

    decoration = {
      blur.enabled = false;
      shadow.enabled = false;
    };

    animations.enabled = false;

    input = {
      kb_layout = "pl";
      kb_options = "kpdl:dot";
      numlock_by_default = true;
    };

    misc = {
      on_focus_under_fullscreen = 1;
    };

    ecosystem = {
      no_donation_nag = true;
      no_update_news = true;
    };
  };
}
