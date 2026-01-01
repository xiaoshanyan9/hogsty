{
  programs.vim = {
    settings = {
      ignorecase = true;
      number = true;
      smartcase = true;
    };
    extraConfig = ''
      set hlsearch
      set scrolloff=3
      set noshowmode
      set termguicolors
      set updatetime=100

      syntax enable
    '';
  };
}
