{ config, pkgs, ... }:
{
  programs.bash.initExtra = ''
    eval "$("${pkgs.coreutils}/bin/dircolors" "${config.xdg.configHome}/dir_colors")"
  '';
}
