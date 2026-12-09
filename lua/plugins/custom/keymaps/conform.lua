local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    {
      '<leader>cf',
      function()
        require('conform').format()
      end,
      desc = 'Format file',
    },
  })
end

return M
