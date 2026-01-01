{ pkgs, ... }:
{
  home.packages = [
    (pkgs.stdenvNoCC.mkDerivation rec {
      pname = "noto-emoji-condensed";
      version = "2.051";
      src = pkgs.fetchFromGitHub {
        owner = "googlefonts";
        repo = "noto-emoji";
        rev = "v${version}";
        sha256 = "1139xqglxgh5dg6qfydz2ghkgcmzrhb351pdnh780bazvvr1yy5a";
      };
      nativeBuildInputs = [
        pkgs.nanoemoji
        pkgs.nototools
      ];
      postPatch = ''
        sed -i '1,/^clipbox_quantization = 32$/ {
            /^clipbox_quantization = 32$/ a\
        \
        ascender = 834\
        descender = -166\
        upem = 1000\
        width = 1000
            $ q 1
        }
        ' colrv1/all.toml

        sed -i '1,/^    Path("fonts\/Noto-COLRv1-noflags\.ttf"),$/ {
            /^    Path("fonts\/Noto-COLRv1-noflags\.ttf"),$/ d
            $ q 1
        }
        1,/^    _set_name(name_table, 12, "https:\/\/github\.com\/googlefonts\/noto-emoji")$/ {
            /^    _set_name(name_table, 12, "https:\/\/github\.com\/googlefonts\/noto-emoji")$/ a\
        \
            _set_name(name_table, 1, "Noto Color Emoji Condensed")\
            _set_name(name_table, 4, "Noto Color Emoji Condensed")\
            _set_name(name_table, 6, "NotoColorEmoji-Condensed")\
            _set_name(name_table, 16, "Noto Color Emoji")\
            _set_name(name_table, 17, "Condensed")
            $ q 1
        }
        1,/^    upem_scale = colr_font\["head"]\.unitsPerEm \/ cbdt_font\["head"]\.unitsPerEm$/ {
            /^    upem_scale = colr_font\["head"]\.unitsPerEm \/ cbdt_font\["head"]\.unitsPerEm$/ c\
            upem_scale = 1000 / cbdt_font["vhea"].advanceHeightMax
            $ q 1
        }
        1,/^        _set_head_version_to_name_version(colr_font)$/ {
            /^        _set_head_version_to_name_version(colr_font)$/ a\
        \
                colr_font["OS/2"].usWidthClass = 3\
                colr_font["OS/2"].yStrikeoutPosition = 274\
                colr_font["post"].underlinePosition = -200
            $ q 1
        }
        ' colrv1_postproc.py
      '';
      buildPhase = ''
        pushd colrv1
        nanoemoji all.toml
        popd
        mv colrv1/build/NotoColorEmoji.ttf fonts/Noto-COLRv1.ttf
        python colrv1_postproc.py
      '';
      installPhase = ''
        install -D -m 644 fonts/Noto-COLRv1.ttf "''${out}/share/fonts/truetype/noto-emoji/NotoColorEmoji-Condensed.ttf"
      '';
    })
  ];
}
