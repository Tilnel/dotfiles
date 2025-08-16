set clipboard=unnamedplus
set nu
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set cindent
set mouse=a
filetype on
filetype plugin on
filetype indent on
set undofile
set undodir=~/.vim/.undo//
set autochdir
set cursorline
set nowrap
set linebreak
set scrolloff=5
set laststatus=2
set incsearch
set hlsearch
set history=1000
set autoread
set wildmenu
set splitbelow
set splitright
" set fdm=syntax
cabbrev h vert help
cabbrev nw set nowr
syntax on
map <C-M> gcc
map <C-W>f <Cmd>Neoformat<CR>
map <C-K> <C-W>-
map <C-J> <C-W>+
map <C-H> <C-W><
map <C-L> <C-W>>
map <C-T> :vert ter<CR>
map <S-F> :Files<CR>
inoremap jj <esc>
inoremap JJ <esc>

set tags=./.tags;,.tags
runtime! ftplugin/man.vim

let s:using_snippets = 0
call plug#begin()
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'Konfekt/FastFold'
Plug 'neoclide/coc.nvim', { 'branch' : 'release' }
Plug 'sbdchd/neoformat'
Plug 'tpope/vim-commentary'
Plug 'udalov/kotlin-vim'
call plug#end()

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

nnoremap <silent> K :call ShowDocumentation()<CR>
" Show hover when provider exists, fallback to vim's builtin behavior.
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('definitionHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~ '\s'
endfunction

inoremap <silent><expr> <Tab>
      \ pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab>
      \ pumvisible() ? "\<C-p>" : "\<S-Tab>"
 

inoremap <expr> <cr> pumvisible() ? "\<C-y>" : "\<C-g>u\<CR>"

autocmd FileType c,cpp,cs setlocal foldmethod=syntax
autocmd FileType python setlocal foldmethod=indent
set foldlevelstart=20

let g:markdown_folding = 1
let g:rst_fold_enabled = 1
let g:tex_fold_enabled = 1
let g:vimsyn_folding = 'af'
let g:xml_syntax_folding = 1
let g:javaScript_fold = 1
let g:sh_fold_enabled= 7
let g:zsh_fold_enable = 1
let g:ruby_fold = 1
let g:perl_fold = 1
let g:perl_fold_blocks = 1
let g:r_syntax_folding = 1
let g:rust_fold = 1
let g:php_folding = 1
let g:fortran_fold=1
let g:clojure_fold = 1
let g:baan_fold=1
nmap zuz <Plug>(FastFoldUpdate)
let g:fastfold_savehook = 1
let g:fastfold_fold_movement_commands = [']z', '[z', 'zj', 'zk']
let g:fastfold_fold_command_suffixes = ['x','X','a','A','o','O','c','C','r','R','m','M','i','n','N']
let g:neoformat_enabled_cpp = ['clangformat']

autocmd FILETYPE c,cpp,cs set formatoptions-=cro
