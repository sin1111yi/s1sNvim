-- Editor mappings; plugin-owned shortcuts live in plugins/custom/keymaps/.
local M = {}

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { 'jk', '<Esc>', mode = 'i', desc = 'Normal mode' },
    { 'kj', '<Esc>', mode = 'i', desc = 'Normal mode' },
    { 'n', 'nzzzv', desc = 'Next search match (centered)' },
    { 'N', 'Nzzzv', desc = 'Previous search match (centered)' },
    { '*', '*zzzv', desc = 'Search word forward (centered)' },
    { '#', '#zzzv', desc = 'Search word backward (centered)' },
    { '<Esc>', '<cmd>nohlsearch<CR><Esc>', desc = 'Clear search highlight' },
    { '<leader>b', group = 'buffer' },
    { '<leader>bn', '<cmd>bnext<CR>', desc = 'Next buffer' },
    { '<leader>bp', '<cmd>bprevious<CR>', desc = 'Previous buffer' },
    { '<leader>w', group = 'window' },
    { '<leader>wh', '<C-w>h', desc = 'Window left' },
    { '<leader>wj', '<C-w>j', desc = 'Window down' },
    { '<leader>wk', '<C-w>k', desc = 'Window up' },
    { '<leader>wl', '<C-w>l', desc = 'Window right' },
    { '<leader>ws', '<cmd>split<CR>', desc = 'Split horizontal' },
    { '<leader>wv', '<cmd>vsplit<CR>', desc = 'Split vertical' },
    { '<leader>wc', '<cmd>close<CR>', desc = 'Close window' },
    { '<leader>wq', '<cmd>quit<CR>', desc = 'Quit window' },
    { '<leader>wo', '<cmd>only<CR>', desc = 'Only this window' },
    { '<leader>w=', '<C-w>=', desc = 'Equalize windows' },
    { '<leader>w+', '<C-w>+', desc = 'Increase height' },
    { '<leader>w-', '<C-w>-', desc = 'Decrease height' },
    { '<leader>w>', '<C-w>>', desc = 'Increase width' },
    { '<leader>w<', '<C-w><', desc = 'Decrease width' },
    { '<leader>r', group = 'settings' },
    { '<leader>rn', '<cmd>set relativenumber!<CR>', desc = 'Toggle relative number' },
    { '<leader>rw', '<cmd>set wrap!<CR>', desc = 'Toggle wrap' },
    { '<leader>rh', '<cmd>set hlsearch!<CR>', desc = 'Toggle search highlight' },
    { '<leader>rc', '<cmd>set list!<CR>', desc = 'Toggle invisible chars' },
    { '<leader>rs', '<cmd>set ignorecase!<CR>', desc = 'Toggle case-sensitive search' },
    {
      '<leader>rk',
      function()
        vim.o.colorcolumn = vim.o.colorcolumn == '' and '80' or ''
      end,
      desc = 'Toggle color column',
    },
    { '<leader>u', group = 'uncommon' },
    { '<leader>utn', '<cmd>tabnew<CR>', desc = 'New tab' },
    { '<leader>utc', '<cmd>tabclose<CR>', desc = 'Close tab' },
    { '<leader>uto', '<cmd>tabonly<CR>', desc = 'Close other tabs' },
    { '<leader>q', '<cmd>quit<CR>', desc = 'Quit' },
    { '<leader>qq', '<cmd>wqa<CR>', desc = 'Save all and quit' },
  })
end

return M
