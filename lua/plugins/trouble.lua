-- plugins/trouble.lua — Diagnostics / quickfix / location list (trouble.nvim, lazy spec)
-- VeryLazy (equivalent to old UIEnter); <leader>cd/cq/cL closures
-- require('trouble') so the plugin must be loaded by then.
-- Leader mappings in plugins/custom/keymaps/trouble.lua.

return {
  'folke/trouble.nvim',
  event = 'VeryLazy',
  config = function()
    require('trouble').setup({})
  end,
}
