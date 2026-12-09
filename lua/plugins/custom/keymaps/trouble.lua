-- Diagnostics, quickfix, and location lists.
local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    {
      '<leader>cd',
      function()
        local total = 0
        for _, count in pairs(vim.diagnostic.count()) do
          total = total + count
        end
        if total > 0 then
          require('trouble').toggle('diagnostics')
        else
          vim.notify('No diagnostics', vim.log.levels.INFO)
        end
      end,
      desc = 'Diagnostics',
    },
    {
      '<leader>cq',
      function()
        if #vim.fn.getqflist() > 0 then
          require('trouble').toggle('quickfix')
        else
          vim.notify('Quickfix is empty', vim.log.levels.INFO)
        end
      end,
      desc = 'Quickfix list',
    },
    {
      '<leader>cL',
      function()
        if #vim.fn.getloclist(0) > 0 then
          require('trouble').toggle('loclist')
        else
          vim.notify('Location list is empty', vim.log.levels.INFO)
        end
      end,
      desc = 'Location list',
    },
  })
end

return M
