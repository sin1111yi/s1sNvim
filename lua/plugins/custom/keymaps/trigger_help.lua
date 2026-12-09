local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>xh', '<cmd>TriggerHelp<CR>', desc = 'Trigger help' },
  })
end

return M
