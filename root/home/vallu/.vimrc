source ~/.vim/custom/keymaps.vim

" =============
" ===== OPTIONS
" =============
scriptencoding utf-8
set encoding=utf-8
set expandtab
set incsearch
set relativenumber
set number
set ruler
set tabstop=4
set cursorline
set colorcolumn=80
set backspace=indent,eol,start
set splitright
set syntax=on
set title
set titlestring=%y\ %F\ %m\ %r
set termguicolors
set wildmenu
set wildmode=longest:list,full
set wrap
set list
" set listchars=eol:§,space:·,tab:→·,trail:•,extends:»,precedes:«
set listchars=space:·,tab:«-»,precedes:🡰,extends:🡲,eol:¶
set fillchars=eob:&
set showtabline=2
set showmatch
set matchpairs+=<:>
set autoindent
set background=dark

" ==========================
" ===== CURSOR VISUAL STYLES
" ==========================
" let &t_EI = "\033[2 q" " NORMAL  █
" let &t_SI = "\033[5 q" " INSERT  |


" === COLOURS ===
" ANSI
let A_RESET   = "\e[0m"
let A_BLACK   = "\e[30m"
let A_RED     = "\e[31m"
let A_GREEN   = "\e[32m"
let A_YELLOW  = "\e[33m"
let A_BLUE    = "\e[34m"
let A_MAGENTA = "\e[35m"
let A_CYAN    = "\e[36m"
let A_WHITE   = "\e[37m"

" old colours
"highlight Normal cterm=NONE gui=NONE
"highlight CursorLine cterm=NONE gui=NONE
"highlight CursorLineNr cterm=NONE gui=NONE
"highlight TabLineSel cterm=NONE gui=NONE
"highlight Normal guibg=NONE guifg=NONE
"highlight CursorLine guibg=#303030
"highlight CursorLineNr guifg=#F8FF00
"highlight ColorColumn guibg=#202050
"highlight LineNr guifg=#757575
"highlight TabLine guibg=#303030 guifg=#FFFFFF
"highlight TabLineFill guibg=#000000
"highlight TabLineSel guibg=#50AA10 guifg=#FFFFFF
"highlight NonText guifg=#505050
"highlight SpecialKey guifg=#505050
"highlight EndOfBuffer guifg=#808080
"highlight SignColumn guibg=#000000 guifg=#FF0000
"highlight TrailingWS guibg=#CC5050 guifg=#FFFFFF

highlight Normal       guifg=#d0d0d0 guibg=NONE    gui=NONE      cterm=NONE
highlight CursorLine                 guibg=#303030 gui=NONE      cterm=NONE
highlight CursorLineNr guifg=#F8FF00               gui=NONE      cterm=NONE
highlight LineNr       guifg=#757575
highlight ColorColumn                guibg=#202050
highlight Visual                     guibg=#404060
highlight Search       guifg=#000000 guibg=#F8FF00
highlight Whitespace   guifg=#505050               gui=nocombine cterm=nocombine
"highlight NonText      guifg=#505050
"highlight SpecialKey   guifg=#505050
"highlight EndOfBuffer  guifg=#808080
highlight SignColumn   guifg=#FF0000 guibg=NONE
highlight TabLine      guifg=#FFFFFF guibg=#303030 gui=NONE      cterm=NONE
highlight TabLineFill                guibg=#000000 gui=NONE      cterm=NONE
highlight TabLineSel   guifg=#FFFFFF guibg=#50AA10 gui=NONE      cterm=NONE
highlight TrailingWS   guifg=#ffffff guibg=#CC5050 gui=nocombine cterm=nocombine
" syntax highlighting
highlight Comment      guifg=#6a6a6a               gui=bold      cterm=bold
highlight Constant     guifg=#e0a060
highlight String       guifg=#98c379
highlight Number       guifg=#e0a060
highlight Identifier   guifg=#7ab0df               gui=NONE      cterm=NONE
highlight Function     guifg=#61afef
highlight Statement    guifg=#c678dd               gui=bold      cterm=bold
highlight PreProc      guifg=#d19a66
highlight Type         guifg=#e5c07b               gui=NONE      cterm=NONE
highlight Special      guifg=#56b6c2
highlight Error        guifg=#ffffff guibg=#CC5050
highlight WarningText  guifg=#ac8020
highlight ErrorText    guifg=#ff2020


" =============
" ===== KEYMAPS
" =============
"inoremap <F1> <C-o>:tabp<CR>
"inoremap <F2> <C-o>:tabn<CR>
" stop Fn keys getting inserted literally in INS mode
let fn_key_num = 1
while fn_key_num <= 12
    execute 'inoremap' '<F' .. fn_key_num .. '>' '<nop>'
    let fn_key_num = fn_key_num + 1
endwhile
map      <F1>    :tabp<CR>
map      <F2>    :tabn<CR>
map      <F3>    <nop>
map      <F4>    :help<CR>
map      <F6>    :set list!<CR>
map      <Space> $
map      <BS>    ^
noremap  <F6>    :set list!<CR>
nnoremap co      :call Copy_Filepath(0)<CR>
nnoremap cp      :call Copy_Filepath(1)<CR>
inoremap <F1>    <Esc>:tabp<CR>i
inoremap <F2>    <Esc>:tabn<CR>i
" these need some fine-tuning
"inoremap <C-b>   <Esc>i
"inoremap <C-f>   <Esc>la
"inoremap <C-a>   <Esc>0i
"inoremap <C-e>   <Esc>$a
"inoremap <C-d>   <Esc>lxi
"inoremap <M-b>   <Esc>lbi
"inoremap <M-f>   <Esc>lwi
" the trailing space is intentional and needed
"inoremap <M-d>   <Esc>ldt 
vnoremap <       <gv
vnoremap >       >gv


" =====================
" ===== CUSTOM COMMANDS
" =====================
command! -bang -nargs=* W write<bang> <args>
command! -bang -nargs=* Q quit<bang> <args>
command! -bang -nargs=* Qa quitall<bang> <args>
command! -bang -nargs=* QA quitall<bang> <args>


" =============
" ===== AUTOCMD
" =============
autocmd BufEnter * match TrailingWS /\s\+$/
autocmd WinEnter * match TrailingWS /\s\+$/

" ====================
" ===== PLUGIN MANAGER
" ====================
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
    silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
call plug#begin()
  " Plug 'itchyny/lightline.vim'
  " Plug 'sheerun/vim-polyglot'
  " Plug 'davidhalter/jedi-vim'
  " Plug 'ervandew/supertab'
  " Plug 'numirias/semshi', { 'do': ':UpdateRemotePlugins' }
  " Plug 'vim-python/python-syntax'
  " Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
  " Plug 'jiangmiao/auto-pairs'
call plug#end()
