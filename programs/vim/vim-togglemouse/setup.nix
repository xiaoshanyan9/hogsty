{ pkgs, ... }:
{
  programs.vim.plugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "vim-togglemouse";
      version = "2014-09-12";
      src = pkgs.fetchFromGitHub {
        owner = "nvie";
        repo = "vim-togglemouse";
        rev = "50ad10ad9811c33f543c93d976a592d67c3589d4";
        sha256 = "1w92p9sy5kgfqajpdgv1rgglfdfiwg8nbh1rrmbw071brnl8apgk";
      };
    })
  ];
}
