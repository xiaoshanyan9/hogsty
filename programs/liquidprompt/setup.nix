{ pkgs, ... }:
{
  programs.bash.initExtra = ''
    . "${pkgs.liquidprompt}/bin/liquidprompt"
  '';
}
