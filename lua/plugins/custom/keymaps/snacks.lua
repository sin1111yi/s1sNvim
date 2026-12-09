-- Snacks-owned buffer, file, grep, and git UI mappings.
local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    {
      'q',
      function()
        local buf = vim.api.nvim_get_current_buf()
        if vim.bo[buf].buftype == '' then
          require('snacks.bufdelete').delete({ buf = buf })
        end
      end,
      desc = 'Close current buffer (window stays)',
    },
    {
      '<leader>bc',
      function()
        require('snacks.bufdelete').delete()
      end,
      desc = 'Close buffer',
    },
    { '<leader>bf', require('plugins.custom.snacks-picker').buffers, desc = 'Buffer picker' },
    { '<leader>f', group = 'find' },
    { '<leader>ff', require('plugins.custom.snacks-picker').files, desc = 'Find files' },
    { '<leader>fb', require('plugins.custom.snacks-picker').buffers, desc = 'Find buffers' },
    { '<leader>fg', require('plugins.custom.snacks-picker').grep, desc = 'Grep files' },
    {
      '<leader>xg',
      function()
        require('snacks.lazygit').open()
      end,
      desc = 'Open lazygit',
    },
    {
      '<leader>xl',
      function()
        require('snacks.lazygit').log()
      end,
      desc = 'Git log',
    },
  })
end

return M
