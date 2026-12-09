-- Buffer navigation and management Leader mappings.
local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<Tab>', '<cmd>BufferLineCycleNext<CR>', desc = 'Next buffer' },
    { '<S-Tab>', '<cmd>BufferLineCyclePrev<CR>', desc = 'Previous buffer' },
    { '<leader>bo', '<cmd>BufferLineCloseOthers<CR>', desc = 'Close other buffers' },
  })
end

return M
