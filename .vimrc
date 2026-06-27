inoremap kj <Esc>

if has('ide')
    set clipboard=unnamed
else
    set clipboard=unnamedplus
endif

nnoremap <s-d> <C-d>zz        " keep cursor centered on scroll
nnoremap <C-u> <C-u>zz