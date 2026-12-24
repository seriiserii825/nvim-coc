" gd in markdown: follow the link under the cursor (or the first one on the line).
" Handles [text](#anchor), [text](file.md#anchor) and URLs. <C-o> jumps back.
lua << EOF
-- GitHub-style heading slug: lowercase, no punctuation, spaces -> dashes
local function slugify(text)
  text = text:gsub('%[([^%]]*)%]%([^%)]*%)', '%1')
  local out = {}
  for _, ch in ipairs(vim.fn.split(vim.fn.tolower(vim.trim(text)), '\\zs')) do
    if ch == ' ' then
      out[#out + 1] = '-'
    elseif ch == '-' or ch == '_' or (vim.fn.charclass(ch) >= 2 and vim.fn.charclass(ch) ~= 3) then
      out[#out + 1] = ch
    end
  end
  return table.concat(out)
end

local function find_heading(anchor)
  local seen, fence = {}, nil
  for lnum, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
    local mark = line:match('^%s*(```+)') or line:match('^%s*(~~~+)')
    if mark then
      if not fence then
        fence = mark
      elseif mark:sub(1, #fence) == fence then
        fence = nil
      end
    elseif not fence then
      local title = line:match('^#+%s+(.-)%s*#*%s*$')
      if title then
        local slug = slugify(title)
        local n = seen[slug] or 0
        seen[slug] = n + 1
        if (n == 0 and slug or slug .. '-' .. n) == anchor then
          return lnum
        end
      end
    end
  end
end

local function link_at_cursor()
  local line, col = vim.api.nvim_get_current_line(), vim.fn.col('.')
  local first, init = nil, 1
  while true do
    local s, e, target = line:find('%[[^%]]*%]%(([^%)%s]+)[^%)]*%)', init)
    if not s then return first end
    if col >= s and col <= e then return target end
    first, init = first or target, e + 1
  end
end

local function follow_link()
  local target = link_at_cursor()
  if not target then
    vim.fn.CocActionAsync('jumpDefinition')
    return
  end
  if target:match('^%a[%w+.-]*:') then
    vim.ui.open(target)
    return
  end
  local path, anchor = target:match('^([^#]*)#?(.*)$')
  path = vim.uri_decode(path)
  anchor = vim.fn.tolower(vim.uri_decode(anchor))
  vim.cmd("normal! m'")
  if path ~= '' then
    if path:sub(1, 1) ~= '/' then path = vim.fn.expand('%:p:h') .. '/' .. path end
    if vim.fn.filereadable(path) == 0 then
      vim.notify('File not found: ' .. path, vim.log.levels.WARN)
      return
    end
    vim.cmd.edit(vim.fn.fnameescape(path))
  end
  if anchor == '' then return end
  local lnum = find_heading(anchor)
  if not lnum then
    vim.notify('Heading not found: #' .. anchor, vim.log.levels.WARN)
    return
  end
  vim.api.nvim_win_set_cursor(0, { lnum, 0 })
  vim.cmd('normal! zvzt')
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('MarkdownLinks', { clear = true }),
  pattern = 'markdown',
  callback = function(args)
    vim.keymap.set('n', 'gd', follow_link, { buffer = args.buf, silent = true, desc = 'Follow markdown link' })
  end,
})
EOF
