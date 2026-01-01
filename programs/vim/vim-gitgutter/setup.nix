{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.vim-gitgutter ];
}
