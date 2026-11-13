{
  lib,
  pkgs,
  ...
}:
{
  hj = {
    packages = with pkgs; [
      git
      gh
    ];

    xdg.config.files = {
      "git/config" = {
        generator = lib.generators.toGitINI;
        value = {
          commit.gpgSign = true;
          tag.gpgSign = true;
          pull.rebase = true; # no ugly merge commits in history
          user = {
            email = "diaxudev@gmail.com"; # GMAIL has let me change my email
            name = "DiaxuDev";
            signingKey = "D9C37820A27A36F2";
          };
        };
      };

      "gh/config.yml" = {
        generator = (pkgs.formats.yaml { }).generate "config.yml";
        value = {
          git_protocol = "ssh";
          color_labels = "enabled";
          telemetry = "disabled";
        };
      };
    };
  };
}
