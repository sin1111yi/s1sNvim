-- plugins/flash.lua — Flash jump navigation (lazy spec)
-- VeryLazy so f/F/t/T jump labels are active from startup.
-- Motion keys are configured in plugins/custom/keymaps/flash.lua.

return {
  'folke/flash.nvim',
  event = 'VeryLazy',
  config = function()
    require('flash').setup({
      modes = {
        char = {
          keys = require('plugins.custom.keymaps.flash').opts.char_keys,
          -- show jump labels on f/F/t/T (default false: incremental only)
          jump_labels = true,
        },
      },
    })
  end,
}
