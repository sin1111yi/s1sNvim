-- plugins/mini-surround.lua — Surround text objects (mini.surround, lazy spec)
-- VeryLazy (equivalent to old UIEnter).
-- Mappings use ( prefix (free, only native sentence-move command):
--   (s = add surround, (d = delete, (r = replace
--   (f = find right surround, (F = find left surround

return {
  'echasnovski/mini.surround',
  event = 'VeryLazy',
  config = function()
    require('mini.surround').setup({
      mappings = require('plugins.custom.keymaps.mini_surround').opts,
    })
  end,
}
