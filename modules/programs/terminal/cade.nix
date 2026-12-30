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
  cfg.zsh.rc = ''
    eval "$(${lib.getExe cade} hook zsh)"

    # This hook is required for zed to pick up cade environment
    # since zed relies on executing `cd`
    # See https://github.com/zed-industries/zed/blob/a83ce67129ca2ba66addf5f5707cd2aa775f9f5b/crates/util/src/shell_env.rs#L127
    typeset -ag chpwd_functions
    if (( ! ''${chpwd_functions[(I)_cade_hook]} )); then
        chpwd_functions=(_cade_hook $chpwd_functions)
    fi
  '';
}
