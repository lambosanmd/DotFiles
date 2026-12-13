nnoremap <leader>ff :Files<CR>
nnoremap <leader>fo :History<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fq :CList<CR> " for quickfix list
nnoremap <leader>fh :Helptags<CR>

" grep current string
nnoremap <leader>fs :Rg <C-r><C-w><CR>

" grep input string
nnoremap <leader>fg :Rg<Space>

"grep for current file name (no extension)
nnoremap <leader>fc :execute 'Rg ' . expand('%:t:r')<CR>

" find files in your vim config
nnoremap <leader>fi :Files ~/.vim<CR>

