{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.tcomment_vim ];
}
