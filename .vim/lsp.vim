" enable diagnostics highlighting
let lspOpts = #{autoHighlightDiags: v:true}
autocmd User LspSetup call LspOptionsSet(lspOpts)
let lspServers = [#{name: 'clangd', filetype: ['c', 'h'], path: 'clangd', args: []}]

autocmd User LspSetup call LspAddServer(lspServers)

" key mappings
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap gl :LspDiag current<CR>
nnoremap <leader>nd :LspDiag next \| LspDiag current<CR>
nnoremap <leader>pd :LspDiag prev \| LspDiag current<CR>
inoremap <silent> <C-Space> <C-x><C-o>

"autocmd FileType c setlocal omnifunc=lsp#complete

autocmd User LspSetup call LspOptionsSet(#{diagSignErrorText: '✘', diagSignWarningText: '▲', diagSignInfoText: '»', diagSignHintText: '⚑', })
