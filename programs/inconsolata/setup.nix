{ pkgs, ... }:
{
  home.packages = [
    (pkgs.stdenvNoCC.mkDerivation rec {
      pname = "inconsolata";
      version = "3.100";
      src = pkgs.fetchFromGitHub {
        owner = "googlefonts";
        repo = "Inconsolata";
        rev = "fc1fc21081558b39a2db43bfd9b65bf9acb50701";
        sha256 = "17ypk7r7fyv61p2gh5v2siix0xccpryfvbb16ywscwa9p16ykgdy";
      };
      installPhase = ''
        install -D -m 644 fonts/otf/Inconsolata-Black.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Black.otf"
        install -D -m 644 fonts/otf/Inconsolata-Bold.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Bold.otf"
        install -D -m 644 fonts/otf/Inconsolata-ExtraBold.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-ExtraBold.otf"
        install -D -m 644 fonts/otf/Inconsolata-ExtraLight.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-ExtraLight.otf"
        install -D -m 644 fonts/otf/Inconsolata-Light.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Light.otf"
        install -D -m 644 fonts/otf/Inconsolata-Medium.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Medium.otf"
        install -D -m 644 fonts/otf/Inconsolata-Regular.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Regular.otf"
        install -D -m 644 fonts/otf/Inconsolata-SemiBold.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-SemiBold.otf"
        install -D -m 644 fonts/otf/Inconsolata-Thin.otf "''${out}/share/fonts/opentype/${pname}/Inconsolata-Thin.otf"
      '';
    })
  ];
}
