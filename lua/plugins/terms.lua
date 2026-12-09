-- Installed by lazy.nvim; keep plugin development in its installed checkout.
return {
  'sin1111yi/terms.nvim',
  cmd = 'Terms',
  dependencies = { 'MunifTanjim/nui.nvim', 'folke/snacks.nvim' },
  opts = function()
    return vim.tbl_deep_extend('force', {
      -- shell = { 'pwsh.exe', '-NoLogo' }, -- nil: detect the OS default
      picker = 'auto',
      window = {
        width = 0.80,
        height = 0.65,
        backdrop = { enabled = true, blend = 40 },
      },
    }, require('plugins.custom.keymaps.terms').opts)
  end,
}
