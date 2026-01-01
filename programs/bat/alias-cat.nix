{ pkgs, ... }:
{
  programs.bash.shellAliases.cat = "\"${pkgs.bat}/bin/bat\" --paging never --style plain";
}
