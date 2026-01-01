{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.vim-cool ];
}
