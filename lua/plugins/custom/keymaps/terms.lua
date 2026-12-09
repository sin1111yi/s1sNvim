-- terms.nvim terminal, manager, and picker key options.
local M = {}

M.opts = {
  keys = {
    n = {
      hide = { '<C-h>', 'q' },
      next = 'tn',
      prev = 'tp',
      scroll_up = '<C-u>',
      scroll_down = '<C-d>',
    },
    t = { hide = '<C-h>', normal = 'jk' },
  },
  manager = {
    keys = {
      down = { 'j', '<Down>' },
      up = { 'k', '<Up>' },
      close = { 'q', '<Esc>' },
      open = '<CR>',
      new = 'a',
      rename = 'r',
      details = 'i',
      terminate = 'd',
      restart = 's',
      confirm = 'y',
      cancel = 'n',
    },
  },
  picker_keys = {
    cancel = '<Esc>',
    new = '<C-a>',
    rename = '<C-r>',
    terminate = '<C-x>',
    restart = '<C-s>',
  },
}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>t', group = 'terminal' },
    { '<leader>tt', '<cmd>Terms toggle<CR>', desc = 'Show / hide terminal' },
    { '<leader>ta', '<cmd>Terms new<CR>', desc = 'New terminal' },
    { '<leader>tn', '<cmd>Terms next<CR>', desc = 'Next terminal' },
    { '<leader>tp', '<cmd>Terms prev<CR>', desc = 'Previous terminal' },
    { '<leader>tl', '<cmd>Terms pick<CR>', desc = 'Terminal picker' },
    { '<leader>tm', '<cmd>Terms manage<CR>', desc = 'Terminal manager' },
  })
end

return M
