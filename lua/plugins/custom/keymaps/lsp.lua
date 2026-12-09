-- LSP actions and buffer-local navigation mappings.
local M = {}

local function lsp_ok()
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then
    return true
  end
  vim.notify('No LSP attached to this buffer', vim.log.levels.INFO)
  return false
end

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>c', group = 'code' },
    {
      '<leader>cr',
      function()
        if lsp_ok() then
          vim.lsp.buf.rename()
        end
      end,
      desc = 'Rename symbol',
    },
    {
      '<leader>ca',
      function()
        if lsp_ok() then
          vim.lsp.buf.code_action()
        end
      end,
      desc = 'Code action',
    },
    {
      '<leader>cs',
      function()
        if lsp_ok() then
          vim.lsp.buf.document_symbol()
        end
      end,
      desc = 'Document symbols',
    },
    {
      '<leader>cS',
      function()
        if lsp_ok() then
          vim.lsp.buf.workspace_symbol()
        end
      end,
      desc = 'Workspace symbols',
    },
  })

  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
    callback = function(event)
      wk.add({
        mode = 'n',
        silent = true,
        buffer = event.buf,
        { 'gd', vim.lsp.buf.definition, desc = 'Go to definition' },
        { 'gD', vim.lsp.buf.declaration, desc = 'Go to declaration' },
        { 'gi', vim.lsp.buf.implementation, desc = 'Go to implementation' },
      })
    end,
  })
end

return M
