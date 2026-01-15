" Plug
call plug#begin('~/.vim/plugged')

Plug 'altercation/vim-colors-solarized'
Plug 'airblade/vim-gitgutter'
" Plug 'ayu-theme/ayu-vim'
Plug 'chriskempson/base16-vim'
Plug 'elixir-editors/vim-elixir'
Plug 'elmcast/elm-vim'
" Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }
Plug 'hashivim/vim-terraform', { 'for': 'terraform' }
Plug 'kien/ctrlp.vim'
Plug 'mattn/emmet-vim'
Plug 'mileszs/ack.vim'
Plug 'morhetz/gruvbox'
Plug 'rhysd/clever-f.vim'
Plug 'rust-lang/rust.vim'
Plug 'scrooloose/nerdtree'
Plug 'tomtom/tcomment_vim'
Plug 'tpope/vim-endwise'
Plug 'tpope/vim-fugitive'
Plug 'honza/vim-snippets'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-rails'
Plug 'sbdchd/neoformat'
Plug 'wikitopian/hardmode'
Plug 'SirVer/ultisnips'

" telescope things
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }

" catppuccin
Plug 'catppuccin/nvim', { 'as': 'catppuccin' }

" LSP support
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'

" Autocompletion
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'

" Treesitter (optional but recommended)
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

" Packer requires this Lua plugin
Plug 'nvim-lua/plenary.nvim'

call plug#end()

" ========================================
" Settings
" ========================================
" tabs
set tabstop=2     "tab width
set shiftwidth=2  "indent size
set expandtab     "use space to instead the tab character
set smarttab

" Line numbers
set relativenumber
set number
set ruler  

" Scroll at bottom of file
set so=7

" 80 chars/line
set textwidth=0
if exists('&colorcolumn')
  set colorcolumn=80
endif

" Keep the cursor on the same column
set nostartofline

" Allow switching buffers without saving
set hidden

" ========================================
" Colours
" ========================================
syntax enable
set termguicolors     " enable true colors support
" let ayucolor="light"  " for light version of theme
" let ayucolor="mirage" " for mirage version of theme
let ayucolor="dark"   " for dark version of theme
" colorscheme ayu
colorscheme catppuccin-macchiato  "catppuccin-frappe ,catppuccin-latte, catppuccin,   catppuccin-mocha

set background=dark


" highlight Visual cterm=NONE ctermbg=76 ctermfg=16 gui=NONE guibg=#5fd700 guifg=#000000
" highlight StatusLine cterm=NONE ctermbg=231 ctermfg=160 gui=NONE guibg=#ffffff guifg=#d70000
" highlight Normal cterm=NONE ctermbg=17 gui=NONE guibg=#00005f
" highlight NonText cterm=NONE ctermbg=17 gui=NONE guibg=#00005f
" Highlighting 
" https://gist.github.com/romainl/379904f91fa40533175dfaec4c833f2f
highlight Normal ctermbg=none
highlight NonText ctermbg=none
highlight Normal guibg=none
highlight NonText guibg=none

" ========================================
" Mappings
" ========================================
" ; as :
noremap ; :

" Easier navigation
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

" Resize splits
nmap <M-Right> :vertical resize +1<CR>
nmap <M-Left> :vertical resize -1<CR>
nmap <M-Down> :resize +1<CR>
nmap <M-Up> :resize -1<CR>

" Set Leader
let mapleader = " "
let maplocalleader = " "

" Writing
nmap <leader>s :w<CR>
nmap <leader><leader> <C-^>

" Tab navigation
nnoremap <C-Left> :tabprevious<CR>
nnoremap <C-Right> :tabnext<CR>

" Escaping
imap jj <esc>

" Disable arrow keys
noremap <Up> <NOP>
noremap <Down> <NOP>
noremap <Left> <NOP>
noremap <Right> <NOP>

" Toggle search highlighting
map <leader>h :set hlsearch!<cr>

" Exit terminal mode with <Esc>
tnoremap <Esc> <C-\><C-n>

" Copy to clipboard
vmap <C-x> :!pbcopy<CR>
vmap <C-c> :w !pbcopy<CR><CR>

" ========================================
" NERD Tree
" ========================================
" Open and close
nmap <leader>n :NERDTreeToggle<CR>
" Show current file
nmap <leader>b :NERDTreeFind<CR>
" View hidden files
let NERDTreeShowHidden=1

" ========================================
" CtrlP 
" ========================================
let g:ctrlp_working_path_mode = 0
let g:ctrlp_max_files = 0
" let g:ctrlp_custom_ignore = {
"   \ 'dir': '\v[\/](\.git|\.hg|\.svn|_site|target|node_modules|bower_components|_build|dist|output|elm-stuff|coverage|deps|tmp)$',
  " \ }
let g:ctrlp_custom_ignore = {
  \ 'dir': '\v[\/](\.git|\.hg|\.svn|_site|target|node_modules|bower_components|_build|output|elm-stuff|coverage|deps|tmp)$',
  \ }

" ========================================
" Elixir
" ========================================

" Format files
let g:neoformat_elixir_exfmt = {
  \ 'exe': 'mix',
  \ 'args': ['format'],
  \ 'replace': 1,
  \ }

let g:neoformat_enabled_elixir = ['exfmt']

augroup filetype_elixir
  autocmd!
  autocmd BufWritePre *.ex Neoformat
  autocmd BufWritePre *.exs Neoformat
augroup END

" ========================================
" Go
" ========================================
" Tabs
au FileType go set noexpandtab
au FileType go set shiftwidth=4
au FileType go set softtabstop=4
au FileType go set tabstop=4

"  Highlighting
let g:go_highlight_build_constraints = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_methods = 1
let g:go_highlight_operators = 1
let g:go_highlight_structs = 1
let g:go_highlight_types = 1

" Auto import dependencies 
let g:go_fmt_command = "goimports"

" let g:python3_host_prog = '~/.asdf/installs/python/3.9.13/bin/python'

" Find files using Telescope command-line sugar.
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>


let g:matchparen_timeout = 20
let g:matchparen_insert_timeout = 20
let g:parinfer_mode = 1


" Rust https://github.com/rust-lang/rust.vim
syntax enable
f
