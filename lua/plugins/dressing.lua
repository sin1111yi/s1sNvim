-- plugins/dressing.lua — Floating vim.ui.select prompts.
-- Snacks owns vim.ui.input; do not replace its centered input window.

return {
  'stevearc/dressing.nvim',
  event = 'VeryLazy',
  dependencies = { 'folke/snacks.nvim' },
  config = function()
    require('dressing').setup({
      input = {
        enabled = false,
      },
      select = {
        backend = { 'builtin' },
        format_item_override = {},
      },
    })
    -- Dressing wraps vim.ui.input even when disabled; restore Snacks
    -- explicitly so its ownership and health check are unambiguous.
    require('snacks.input').enable()
  end,
}
