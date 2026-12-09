-- plugins/cmp.lua — Autocompletion (lazy spec list: nvim-cmp + LuaSnip +
-- cmp-buffer + cmp-path + cmp-cmdline + cmp-nvim-lsp + cmp_luasnip)
-- nvim-cmp loads on InsertEnter/CmdlineEnter; its sources load as
-- its deps. Mapping configuration is read without loading which-key.

return {
  {
    'hrsh7th/nvim-cmp',
    event = { 'InsertEnter', 'CmdlineEnter' },
    dependencies = {
      'L3MON4D3/LuaSnip',
      'saadparwaiz1/cmp_luasnip',
      'hrsh7th/cmp-buffer',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-cmdline',
    },
    config = function()
      local cmp = require('cmp')
      -- cmp.setup is a callable table; use its explicit table API for LuaLS.
      local setup = cmp.setup --[[@as cmp.SetupProperty]]
      local keymaps = require('plugins.custom.keymaps.cmp')
      setup.global({
        snippet = {
          expand = function(args)
            pcall(function()
              require('luasnip').lsp_expand(args.body)
            end)
          end,
        },
        mapping = keymaps.insert(cmp),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
        }, {
          { name = 'buffer' },
          { name = 'path' },
        }),
      })
      cmp.register_source('native_cmdline', require('plugins.custom.cmdline-source').new())
      setup.cmdline(':', {
        mapping = keymaps.cmdline(cmp),
        sources = { { name = 'native_cmdline' } },
        matching = vim.tbl_extend('force', cmp.get_config().matching, {
          disallow_symbol_nonprefix_matching = false,
        }),
      })
    end,
  },
  -- cmp-nvim-lsp: declared here (no own trigger), pulled in by lspconfig deps
}
