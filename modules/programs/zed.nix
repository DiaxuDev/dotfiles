{
  lib,
  pkgs,
  inputs',
  ...
}:
{
  hj = {
    # for an unknown reason nixd refuses to accept my custom formatter command so nixfmt is here as a workaround
    packages = with pkgs; [
      zed-editor
    ];

    xdg.config.files."zed/settings.json" = {
      generator = lib.generators.toJSON { };
      value = {
        theme = "Gruvbox Dark";
        icon_theme = "Material Icon Theme";
        auto_install_extensions = lib.genAttrs [ "emmet" "html" "material-icon-theme" "nix" ] (_: true);
        disable_ai = true;
        project_panel.dock = "left";
        load_direnv = "shell_hook";
        diagnostics.inline.enabled = true;
        format_on_save = "on";
        telemetry = {
          diagnostics = false;
          metrics = false;
        };
        git_panel.tree_view = true;
        languages = {
          Nix = {
            language_servers = [
              "nib"
              "!nixd"
              "!nil"
            ];
          };
          Rust = {
            hard_tabs = false;
          };
        };
        lsp = {
          nib = {
            binary = {
              path = lib.getExe inputs'.nib.packages.default;
              # This should be set by the extension but
              # since the path is also set here zed ignores
              # lsp configuration provided by the extension alltogether
              # See https://github.com/zed-industries/zed/issues/45209
              arguments = [ "lsp" ];
            };
            settings = {
              configurationPreference = "filesystemFirst";
              configuration = {
                format.command = [ (lib.getExe pkgs.nixfmt) ];
              };
            };
          };
          package-version-server.binary.path = lib.getExe pkgs.package-version-server;
        };
        prettier = {
          htmlWhitespaceSensitivity = "ignore";
        };
      };
    };

    xdg.data.files."zed/extensions/installed/nib".source = inputs'.nib.packages.zed-extension;
  };
}
