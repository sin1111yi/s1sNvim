-- plugins/which-key.lua — Key binding management (v3 API, lazy spec)
-- VeryLazy: configure which-key, then load editor and plugin mapping modules.

return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  config = function()
    local wk = require('which-key')

    wk.setup({
      preset = 'classic',
      delay = function(ctx)
        return ctx.plugin and 0 or 200
      end,
      icons = { mappings = true, colors = true },
      plugins = {
        presets = {
          operators = true,
          motions = true,
          text_objects = true,
          windows = true,
          nav = true,
          z = true,
          g = true,
        },
      },
    })

    -- All keybindings registered centrally (must run after wk.setup)
    require('plugins.custom.keymaps').setup()
  end,
}
