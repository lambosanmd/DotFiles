set termguicolors
set laststatus=2
set noshowmode

let g:tokyonight_enable_italic = 1
let g:lightline = { 'colorscheme' : 'tokyonight', 'active' : { 'left' : [[ 'mode', 'paste' ], [ 'gitbranch', 'readonly', 'filename', 'modified' ]], 'right' : [[ 'lineinfo' ], [ 'fileformat', 'fileencoding', 'filetype' ]] }, 'component_function' : { 'gitbranch' : 'FugitiveHead', 'filename' : 'LightlineFilename' } }

function! LightlineFilename()
    return expand('%:t') !=# '' ? expand('%:t') : '[No Name]'
endfunction

colorscheme tokyonight

