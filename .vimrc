" Recriado a partir do visual do vídeo (não é o arquivo original do autor)
set nocompatible

" --- Instala o vim-plug sozinho (precisa de curl) ---
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'morhetz/gruvbox'
call plug#end()

" --- Básico ---
filetype plugin indent on
syntax on
set encoding=utf-8
set number
set expandtab tabstop=2 shiftwidth=2 softtabstop=2
set autoindent
set backspace=indent,eol,start
set hidden
set laststatus=2
set showmode
set updatetime=300
set signcolumn=auto

" --- Aparência ---
set termguicolors
set background=dark
let g:gruvbox_contrast_dark = 'hard'
silent! colorscheme gruvbox
let g:airline_theme = 'dark'
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'

" --- Autocomplete (coc + clangd) ---
let g:coc_global_extensions = ['coc-clangd', 'coc-pyright', 'coc-rust-analyzer']
inoremap <silent><expr> <Tab> coc#pum#visible() ? coc#pum#next(1) : "\<Tab>"
inoremap <silent><expr> <S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<S-Tab>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gr <Plug>(coc-references)
nmap <leader>rn <Plug>(coc-rename)
