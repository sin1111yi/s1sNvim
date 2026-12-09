local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>xm', '<cmd>WokaMarkManage<CR>', desc = 'Wokamark manage' },
  })
end

return M
