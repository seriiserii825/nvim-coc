" In-editor markdown preview (browser preview: <leader>mp in markdown-preview.vim)
" Off by default, <leader>mr toggles it for the current buffer.
lua << EOF
local ok, render_markdown = pcall(require, 'render-markdown')
if not ok then
  return -- plugin not installed yet, run :PlugInstall
end

render_markdown.setup({
  enabled = false,
  file_types = { 'markdown' },
  latex = { enabled = false },
})

vim.keymap.set('n', '<leader>mr', function()
  render_markdown.buf_toggle()
end, { silent = true, desc = 'Toggle markdown preview in editor' })
EOF
