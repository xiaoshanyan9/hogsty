{ pkgs, ... }:
{
  home.packages = [
    (pkgs.stdenvNoCC.mkDerivation rec {
      pname = "hyqihei";
      version = "9.00.00";
      dontUnpack = true;
      installPhase = ''
        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_25S.otf";
            sha256 = "06j96nqighx8n5ima6rxnjdkfdvwy8zhy2l6c84aahaynkb84rj7";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_25S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_30S.otf";
            sha256 = "1k8vb5afvgpalihrx3fcbxhzdsaj44ms44dzbslpkyyskphcm0l2";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_30S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_35S.otf";
            sha256 = "0ki15m406n0nccnmp03q3r3866yban8m11sx8fz20ik5wzx1yap1";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_35S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_40S.otf";
            sha256 = "05yb0d8vbvplhjcgpv96dsf356f458ql65db8xgsqsj7yvxvydnd";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_40S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_45S.otf";
            sha256 = "0imikn4ns2sa5iackwrh80n1px13rrlm3rf2x17svn7crx6pd2p0";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_45S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_50S.otf";
            sha256 = "1kvqabzwb2y00yg0fvwibdg9nlpy3c7gfcyr2rqfb8ai1iqyy6nr";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_50S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_55S.otf";
            sha256 = "0vz0jdh2jbiy0y9q9mm9l2jf8vnnx2qwr5llgn838hmn45idsf5l";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_55S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_60S.otf";
            sha256 = "15d0m7mj4ax3szqjz0qrid6az0kg0xmcabiv98nnay9fwdqcaylz";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_60S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_65S.otf";
            sha256 = "1ffcp6wbgfl9lxnqxhk94fp0p2m040dr5jr4yypffwrb5gmshbd5";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_65S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_70S.otf";
            sha256 = "106266vzlyzwvha2xr6r7ghqn4gbwd05nw1h7q4kxzrp1zcv83nx";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_70S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_75S.otf";
            sha256 = "03xc25wclyjl4wb691qdd749j5s4w29vqldhx1v0l4iqsdw4kcy2";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_75S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_80S.otf";
            sha256 = "1aa4d0m4rl80vdfc1wbbdrr5fafri74g620ns81dwsvf390xsaal";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_80S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_85S.otf";
            sha256 = "04grm1vvaws9v82krv1jcd8yj130j1fcw4yp6mrksi1bczmg28n9";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_85S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_90S.otf";
            sha256 = "1f1bcjfbs2gg8n52rgwp9xh57r2psd46gqzgmhwh4gy94m7padqd";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_90S.otf"

        install -D -m 644 "${
          pkgs.fetchurl {
            url = "https://hellofonts.oss-cn-beijing.aliyuncs.com/汉仪旗黑/${version}/HYQiHei_95S.otf";
            sha256 = "046a744m95qbfcxngyk2nmnggz5cxdc1yzz130qwlq0ga4yv39qa";
          }
        }" "''${out}/share/fonts/opentype/${pname}/HYQiHei_95S.otf"
      '';
    })
  ];
}
