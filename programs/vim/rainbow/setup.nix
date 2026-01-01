{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.rainbow ];
}
