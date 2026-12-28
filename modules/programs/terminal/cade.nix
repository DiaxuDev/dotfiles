{
  lib,
  pkgs,
  inputs',
  ...
}:
let
  cade = inputs'.cade.packages.default;
in
{
  hj = {
    packages = [ cade ];
  };
  cfg.zsh.rc = ''eval "$(${lib.getExe cade} hook zsh)"'';
}
