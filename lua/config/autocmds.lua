-- config/autocmds.lua — Built-in general autocmds
-- Plugin lazy loading is handled by lazy.nvim (see lua/config/lazy.lua)

local au = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

local gen = augroup('General', { clear = true })

-- Session restore or a buffer switch can replace Lazy's popup contents
-- while leaving its window/backdrop over the editor. Close only that
-- stale container; keep every editing buffer and split intact.
local function close_stale_lazy()
  local lazy_view = package.loaded['lazy.view']
  local view = lazy_view and lazy_view.view
  if not view or not view.win or not vim.api.nvim_win_is_valid(view.win) then
    return
  end
  local buf = vim.api.nvim_win_get_buf(view.win)
  if buf ~= view.buf or vim.bo[buf].filetype ~= 'lazy' then
    view:close({ wipe = false })
  end
end

au({ 'BufWinEnter', 'SessionLoadPost', 'VimEnter' }, {
  group = gen,
  callback = function()
    vim.schedule(close_stale_lazy)
  end,
})
vim.schedule(close_stale_lazy)

-- Return to last edit position when reopening a file
au('BufReadPost', {
  group = gen,
  pattern = '*',
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local lc = mark[1]
    if lc > 1 and lc <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Highlight yanked text briefly
au('TextYankPost', {
  group = gen,
  pattern = '*',
  callback = function()
    vim.highlight.on_yank({ higroup = 'IncSearch', timeout = 200 })
  end,
})

-- Auto-resize splits on window resize
au('VimResized', {
  group = gen,
  pattern = '*',
  command = 'tabdo wincmd =',
})

-- Disable line numbers and cursorline in terminal buffers
au('TermOpen', {
  group = gen,
  pattern = '*',
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.cursorline = false
    if not vim.b.terms then
      vim.cmd('startinsert')
    end
  end,
})

-- Spell-check for specific filetypes
au('FileType', {
  group = gen,
  pattern = { 'markdown', 'text', 'gitcommit' },
  callback = function()
    vim.opt_local.spell = true
  end,
})

-- Format on save (opt-in per buffer: vim.b.autoformat = true)
au('BufWritePre', {
  group = gen,
  pattern = '*',
  callback = function(args)
    if vim.b[args.buf] and vim.b[args.buf].autoformat then
      vim.lsp.buf.format({ bufnr = args.buf })
    end
  end,
})

-- Auto-save current buffer (only real files with pending changes)
local function autosave()
  if vim.bo.modified and vim.bo.buftype == '' and vim.fn.expand('%') ~= '' then
    vim.cmd('silent! write')
  end
end

au('FocusLost', { group = gen, pattern = '*', callback = autosave })
au('BufLeave', { group = gen, pattern = '*', callback = autosave })
au('InsertLeave', { group = gen, pattern = '*', callback = autosave })
