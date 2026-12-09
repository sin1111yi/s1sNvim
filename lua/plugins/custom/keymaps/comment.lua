-- Comment.nvim mappings.
local M = {}

M.opts = {
  mappings = { basic = true, extra = true },
  toggler = { line = 'g//', block = 'gb/' },
  opleader = { line = 'g/', block = 'gb/' },
  extra = { above = 'gcO', below = 'gco', eol = 'gcA' },
}

return M
