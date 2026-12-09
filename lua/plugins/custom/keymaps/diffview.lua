-- Diffview Leader shortcuts.
local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>g', group = 'git' },
    { '<leader>gd', '<cmd>DiffviewOpen HEAD<CR>', desc = 'Review working tree changes' },
    { '<leader>gq', '<cmd>DiffviewClose<CR>', desc = 'Close Diffview' },
  })
end

return M
