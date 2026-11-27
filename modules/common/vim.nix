{ pkgs, ... }:

{
  environment.variables.EDITOR = "vim";

  environment.systemPackages = with pkgs; [
    (vim-full.customize {
      vimrcConfig.customRC = ''
        " General settings
        set nocompatible
        syntax on
        filetype plugin indent on

        " Interface
        set relativenumber
        set ruler
        set showcmd
        set showmode
        set cursorline
        set wildmenu
        set scrolloff=5
        set laststatus=2

        " Indentation
        set tabstop=4
        set shiftwidth=4
        set expandtab
        set autoindent

        " Searching
        set ignorecase
        set smartcase
        set incsearch
        set hlsearch

        " Usability
        set backspace=indent,eol,start
        set mouse=a
        set hidden
        set splitbelow
        set splitright

        " Appearance
        set background=dark
        colorscheme evening
      '';

      vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
        start = [
          vim-nix
          vim-airline
          vim-surround
          vim-commentary
          typst-vim
        ];
      };
    })
  ];
}
