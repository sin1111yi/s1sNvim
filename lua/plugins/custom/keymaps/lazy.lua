local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>x', group = 'extra' },
    { '<leader>xz', '<cmd>Lazy<CR>', desc = 'Open Lazy (plugin manager)' },
    {
      '<leader>xu',
      function()
        require('plugins.custom.config-update').run()
      end,
      desc = 'Update config (git pull + notify)',
    },
  })
end

return M
