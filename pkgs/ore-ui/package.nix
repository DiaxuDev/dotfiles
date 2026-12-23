{
  lib,
  stdenvNoCC,
  fetchFromGitHub,

  theme ? "dark",
  variant ? "emerald",
}:

assert lib.assertOneOf "theme" theme [
  "dark"
  "light"
];

assert lib.assertOneOf "variant" variant [
  "amethyst"
  "diamond"
  "emerald"
];

let
  themeName = "Ore UI - ${lib.toSentenceCase theme} ${lib.toSentenceCase variant}";
  iconThemeName = "Ore UI - Icon Pack";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ore-ui";
  version = "1.2";

  src = fetchFromGitHub {
    owner = "ninsent";
    repo = "Ore-UI-theme-pack";
    tag = finalAttrs.version;
    hash = "sha256-bIZUCKLDZW334s93OwvwewGiSrmPFADEoalhuDXlf1M=";
  };

  passthru = { inherit themeName iconThemeName; };

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/PrismLauncher/iconthemes
    cp -r '${iconThemeName}' $out/share/PrismLauncher/iconthemes

    mkdir -p $out/share/PrismLauncher/themes
    cp -r '${themeName}' $out/share/PrismLauncher/themes

    find $out/share/PrismLauncher -type f \( -name '*.md' -o -name '*.license' -o -iname 'preview*' \) -delete

    runHook postInstall
  '';

  meta = {
    description = "Minecraft Bedrock inspired Ore UI theme for Prism Launcher";
    homepage = "https://github.com/ninsent/Ore-UI-theme-pack";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
