-- plugins/mini-pairs.lua — Auto-pair brackets/quotes (mini.pairs, lazy spec)
-- VeryLazy (equivalent to old UIEnter); paired before first InsertEnter.
-- Default mappings: () [] {} "" '' `` (auto-close, skip-over, delete pairs).
-- Customize mappings in plugins/custom/keymaps/mini_pairs.lua; see :h mini.pairs.

return {
  'echasnovski/mini.pairs',
  event = 'VeryLazy',
  config = function()
    require('mini.pairs').setup(require('plugins.custom.keymaps.mini_pairs').opts)
  end,
}
