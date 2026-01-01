{ pkgs, ... }:
{
  programs.vim.plugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "vim-togglenumber";
      version = "2020-07-03";
      src = pkgs.fetchFromGitHub {
        owner = "tkhoa2711";
        repo = "vim-togglenumber";
        rev = "9d34b620a541d785c381c26b630eb2bb09848f12";
        sha256 = "0jci8jn5xzhfjwi1i6qlppm57gc8v0jfyy0z7amxqqb7iqm50883";
      };
    })
  ];
}
