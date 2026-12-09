-- Load every keymap module after which-key is configured.
local M = {}

local modules = {
  'bufferline',
  'conform',
  'diffview',
  'lazy',
  'lsp',
  'nvim_tree',
  'snacks',
  'terms',
  'trigger_help',
  'trouble',
  'wokamark',
}

function M.setup()
  local wk = require('which-key')
  require('config.keymaps').setup(wk)
  for _, name in ipairs(modules) do
    require('plugins.custom.keymaps.' .. name).setup(wk)
  end
end

return M
