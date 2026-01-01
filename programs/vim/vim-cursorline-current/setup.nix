{ pkgs, ... }:
{
  programs.vim.plugins = [
    (pkgs.vimUtils.buildVimPlugin rec {
      pname = "vim-cursorline-current";
      version = "3.0.2";
      src = pkgs.fetchurl {
        url = "https://dev.sanctum.geek.nz/cgit/vim-cursorline-current.git/snapshot/vim-cursorline-current-${version}.tar.gz";
        sha256 = "0l1c8zbjy6p6fb3akp5fcnfyq6jkk8b6kvdd05inam2yxwihpn31";
      };
    })
  ];
}
