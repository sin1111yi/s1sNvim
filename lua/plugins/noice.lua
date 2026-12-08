-- Noice owns the native : command line; Snacks owns vim.ui.input.
return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  dependencies = { 'MunifTanjim/nui.nvim' },
  opts = {
    cmdline = { enabled = true, view = 'cmdline_popup' },
    views = {
      cmdline_popup = {
        position = { row = '50%', col = '50%' },
        size = { width = 60, height = 'auto' },
      },
    },
    messages = { enabled = false },
    popupmenu = { enabled = true, backend = 'nui' },
    notify = { enabled = false },
    lsp = {
      progress = { enabled = false },
      hover = { enabled = false },
      signature = { enabled = false },
      message = { enabled = false },
    },
  },
}
