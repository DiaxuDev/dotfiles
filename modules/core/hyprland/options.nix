{ lib, config, ... }:
let
  inherit (builtins) isString;
  inherit (lib)
    mkOption
    types
    concatLines
    mapAttrsToList
    ;
  inherit (lib.generators) toLua;
  inherit (types)
    attrsOf
    anything
    either
    str
    submodule
    listOf
    ;

  toLua' = toLua { multiline = false; };

  mkBind =
    k: v:
    let
      x =
        if isString v then
          {
            exec = v;
            flags = [ ];
          }
        else
          v;

    in
    ''hl.bind("${k}", ${x.exec}, ${toLua' x.flags})'';

  mkWindowRule = v: "hl.window_rule(${toLua' v})";

  cfg = config.cfg.hyprland;
in
{
  options.cfg.hyprland = {
    config = mkOption { type = attrsOf anything; };

    binds = mkOption {
      type = attrsOf (
        either str (submodule {
          options = {
            exec = mkOption { type = str; };
            flags = mkOption {
              type = attrsOf anything;
            };
          };
        })
      );
    };

    windowRules = mkOption { type = listOf (attrsOf anything); };
  };

  config = {
    hj.xdg.config.files."hypr/hyprland.lua".text = concatLines (
      [ "hl.config(${toLua' cfg.config})" ]
      ++ (mapAttrsToList mkBind cfg.binds)
      ++ (map mkWindowRule cfg.windowRules)
    );
  };
}
