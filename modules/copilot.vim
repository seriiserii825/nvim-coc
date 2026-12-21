" Copilot
imap <silent><script><expr> <C-l> copilot#Accept("\<CR>")

let g:copilot_no_tab_map = v:true

" Use the language server bundled with the plugin instead of fetching it via npx
" on every start (npx install was failing: exit 127, copilot-language-server not found)
let g:copilot_version = v:false

nmap <leader>ce :Copilot enable<CR>
nmap <leader>cd :Copilot disable<CR>


" Cycle through suggestions
imap <M-;> <Plug>(copilot-next)

" Trigger a new suggestion manually
imap <M-,> <Plug>(copilot-suggest)






