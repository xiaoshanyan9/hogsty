{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.lightline-vim ];
}
