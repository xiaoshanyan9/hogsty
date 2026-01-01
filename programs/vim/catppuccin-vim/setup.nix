{ pkgs, ... }:
{
  programs.vim.plugins = [ pkgs.vimPlugins.catppuccin-vim ];
}
