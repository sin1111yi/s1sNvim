-- plugins/lsp.lua — LSP setup (nvim-lspconfig, lazy spec)
-- Uses built-in vim.lsp.config() instead of deprecated require('lspconfig').setup()
-- See :help lspconfig-nvim-0.11 for migration details.
-- Loads on first BufReadPre/BufNewFile (slightly earlier than old FileType
-- first-match; equivalent). Deps: mason, mason-lspconfig (declared in
-- mason.lua), cmp-nvim-lsp (declared in cmp.lua).

return {
  'neovim/nvim-lspconfig',
  -- BufEnter in addition to BufReadPre/BufNewFile: some open paths
  -- (session restore, Windows drag-open) may not fire BufReadPre while
  -- the lazy listener is arming; BufEnter fires on every buffer entry.
  event = { 'BufReadPre', 'BufNewFile', 'BufEnter' },
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    -- Load the plugin body: registers server default configs. We use
    -- vim.lsp.config() / vim.lsp.enable() for setup, but require('lspconfig')
    -- must stay (see :help lspconfig-nvim-0.11 migration notes).
    --
    -- NOTE: :LspInfo/:LspStart/:LspLog do NOT exist on Nvim 0.12+ — the
    -- builtin :lsp command group (:lsp restart/:lsp stop/:lsp enable)
    -- replaces them, and nvim-lspconfig skips defining its own when
    -- :lsp is present. Use `:checkhealth vim.lsp` for status instead.
    require('lspconfig')

    -- LSP keymaps are registered centrally after which-key setup.
    -- (applied via plugins/custom/keymaps/lsp.lua on LspAttach).

    -- nvim-cmp capabilities (shared by all servers, set as global default)
    local capabilities = require('cmp_nvim_lsp').default_capabilities()
    vim.lsp.config('*', { capabilities = capabilities })

    -- ── Server configs ────────────────────────────────────────────
    -- nvim-lspconfig provides defaults for cmd/filetypes/root_markers.
    -- We only override settings sections; vim.lsp.enable() activates.

    -- Rust Analyzer
    vim.lsp.config('rust_analyzer', {
      settings = {
        ['rust-analyzer'] = {
          cargo = { allFeatures = true, buildScripts = { enable = true } },
          checkOnSave = true, -- newer rust-analyzer: boolean; command moved to check
          check = { command = 'clippy' },
          procMacro = { enable = true },
          inlayHints = {
            enable = true,
            typeHints = true,
            parameterHints = true,
            chainingHints = true,
            closingBraceHints = true,
          },
        },
      },
    })
    vim.lsp.enable('rust_analyzer')

    -- Lua Language Server
    vim.lsp.config('lua_ls', {
      on_init = require('plugins.custom.lua-ls').on_init,
      settings = {
        Lua = {
          runtime = {
            version = 'LuaJIT',
            path = { '?.lua', '?/init.lua', 'lua/?.lua', 'lua/?/init.lua' },
          },
          diagnostics = { globals = { 'vim' } },
          workspace = {
            library = { vim.env.VIMRUNTIME .. '/lua' },
            checkThirdParty = false,
          },
          telemetry = { enable = false },
        },
      },
    })
    vim.lsp.enable('lua_ls')

    -- clangd (C/C++)
    vim.lsp.config('clangd', {
      cmd = {
        'clangd',
        '--background-index',
        '--clang-tidy',
        '--header-insertion=iwyu',
      },
    })
    vim.lsp.enable('clangd')

    -- Verilog/SystemVerilog: Mason's verible package includes the LSP and formatter.
    vim.lsp.config('verible', {
      cmd = { 'verible-verilog-ls', '--rules=-no-tabs,-no-trailing-spaces' },
    })
    vim.lsp.enable('verible')

    -- Tcl and Vivado XDC constraints (tclint also supplies tclfmt).
    vim.lsp.config('tclsp', {
      init_options = {
        globalSettings = { configPath = vim.fn.stdpath('config') .. '/tclint.toml' },
      },
    })
    vim.lsp.enable('tclsp')

    -- Diagnostic display
    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      float = { border = 'rounded', source = true },
    })
  end,
}
