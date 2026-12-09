-- nvim-tree buffer-local mappings and its global Leader group.
local M = {}

function M.on_attach(bufnr)
  local api = require('nvim-tree.api')
  require('which-key').add({
    mode = 'n',
    silent = true,
    buffer = bufnr,
    nowait = true,
    { 'j', '<Down>', desc = 'nvim-tree: Down' },
    { 'k', '<Up>', desc = 'nvim-tree: Up' },
    { 'h', api.node.navigate.parent_close, desc = 'nvim-tree: Collapse directory' },
    {
      'l',
      function()
        local node = api.tree.get_node_under_cursor()
        if not node or node.name == '..' then
          return
        end
        api.node.open.edit(node)
      end,
      desc = 'nvim-tree: Expand / open',
    },
    { '<CR>', api.node.open.edit, desc = 'nvim-tree: Open' },
    { '>', api.node.navigate.parent_close, desc = 'nvim-tree: Collapse directory' },
    { '<', api.node.open.edit, desc = 'nvim-tree: Expand directory' },
    { 'a', api.fs.create, desc = 'nvim-tree: Create' },
    { 'd', api.fs.remove, desc = 'nvim-tree: Delete' },
    { 'r', api.fs.rename, desc = 'nvim-tree: Rename' },
    { 'R', api.tree.reload, desc = 'nvim-tree: Refresh' },
    { 'x', api.fs.cut, desc = 'nvim-tree: Cut' },
    { 'y', api.fs.copy.filename, desc = 'nvim-tree: Copy name' },
    { '<C-]>', api.tree.change_root_to_node, desc = 'nvim-tree: CD' },
    { 'q', api.tree.close, desc = 'nvim-tree: Close' },
    { 'g?', api.tree.toggle_help, desc = 'nvim-tree: Help' },
  })
end

function M.setup(wk)
  wk.add({
    mode = 'n',
    silent = true,
    { '<leader>e', '<cmd>NvimTreeToggle<CR>', desc = 'Toggle file explorer' },
    { '<leader>ed', require('plugins.custom.snacks-picker').dirs, desc = 'Open directory' },
    {
      '<leader>eh',
      function()
        require('nvim-tree.api').filter.dotfiles.toggle()
      end,
      desc = 'Toggle hidden files',
    },
  })
end

return M
