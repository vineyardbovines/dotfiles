" Keep editing lightweight. Use the system clipboard and two-space indentation.
set number cursorline scrolloff=4
set expandtab shiftwidth=2 softtabstop=-1
set ignorecase smartcase
set clipboard+=unnamedplus
set laststatus=3

" Theme follows the terminal background (Mocha or Latte).
set termguicolors
colorscheme catppuccin

lua << LUA
vim.pack.add({
  'https://github.com/prichrd/netrw.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
})
require('netrw').setup({})
LUA

" Built-in netrw tree. Open files in the previous window.
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 28
let g:netrw_browse_split = 4
let g:netrw_list_hide = '\(^\|/\)\(\.git\|node_modules\|\.DS_Store\)\(/\|$\)'

nnoremap <silent> <C-n> <Cmd>Lexplore<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l

function! s:OpenTree() abort
  " Leave headless jobs, stdin, Git prompts and explicit layouts alone.
  if empty(nvim_list_uis()) || exists('s:stdin') || &diff || &filetype =~# '^git'
        \ || argc() > 1 || winnr('$') > 1 || tabpagenr('$') > 1
    return
  endif

  if argc() == 0 || isdirectory(argv(0))
    let dir = argc() ? argv(0) : getcwd()
    enew
    execute 'Lexplore' fnameescape(dir)
  elseif &buftype ==# '' && argv(0) !=# '-'
    execute 'Lexplore' fnameescape(expand('%:p:h'))
    wincmd p
  endif
endfunction

augroup startup_tree
  autocmd!
  " Override netrw’s buffer-local refresh shortcut in the sidebar.
  autocmd FileType netrw nnoremap <buffer> <C-l> <C-w>l
  autocmd StdinReadPre * let s:stdin = 1
  " Wait until OptionSet events are enabled for netrw icons.
  autocmd VimEnter * call timer_start(0, {-> s:OpenTree()})
augroup END
