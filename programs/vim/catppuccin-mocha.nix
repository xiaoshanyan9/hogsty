{ lib, ... }:
{
  programs.vim.extraConfig = lib.mkAfter ''
    colorscheme catppuccin_mocha

    highlight DiffAdd guifg=NONE guibg=#222f2e
    highlight DiffChange guifg=NONE guibg=#372c2c
    highlight DiffDelete guibg=#351c2f
    highlight DiffText guifg=NONE guibg=#684928
    highlight Added guifg=#a6e3a1
    highlight Changed guifg=#f9e2af
    highlight Removed guifg=#f38ba8
    highlight GitGutterAdd guifg=#a6e3a1
    highlight GitGutterChange guifg=#f9e2af
    highlight GitGutterDelete guifg=#f38ba8
  '';
}
