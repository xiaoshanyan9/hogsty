{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.vim-better-whitespace ];
}
