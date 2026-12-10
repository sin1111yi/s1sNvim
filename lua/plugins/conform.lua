-- plugins/conform.lua — Code formatting (conform.nvim, lazy spec)
-- VeryLazy (equivalent to old UIEnter); format_on_save must be in place
-- before the first BufWritePre. Manual format via <leader>cf.
-- Formatters (stylua/ruff/rustfmt/clang-format/etc.) must be installed
-- (Mason or system packages).

return {
  'stevearc/conform.nvim',
  event = 'VeryLazy',
  config = function()
    require('conform').setup({
      formatters_by_ft = {
        lua = { 'stylua' },
        rust = { 'rustfmt' },
        c = { 'clang-format' },
        cpp = { 'clang-format' },
        sh = { 'shfmt' },
        toml = { 'taplo' },
        verilog = { 'verible' },
        systemverilog = { 'verible' },
        tcl = { 'tclfmt' },
        sdc = { 'tclfmt' },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = 'fallback',
      },
    })
  end,
}
