-- plugins/nvim-tree.lua — File explorer (nvim-tree, lazy spec)

return {
  'nvim-tree/nvim-tree.lua',
  event = 'VeryLazy',
  config = function()
    -- Disable built-in netrw explorer
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    local watcher_ignore_dirs = require('config.nvim-tree').watcher_ignore_dirs

    require('nvim-tree').setup({
      view = { width = 30 },
      -- Don't hijack the startup buffer: the tree opens in its own left
      -- window and the native edit buffer stays on the right.
      hijack_directories = { enable = false },
      hijack_unnamed_buffer_when_opening = false,
      renderer = {
        group_empty = true,
        highlight_hidden = 'all',
      },
      filters = {
        dotfiles = false, -- show hidden files
      },
      filesystem_watchers = {
        ignore_dirs = function(path)
          for name in path:gmatch('[^/\\]+') do
            if vim.tbl_contains(watcher_ignore_dirs, name) then
              return true
            end
          end
          return false
        end,
      },
      on_attach = require('plugins.custom.keymaps.nvim_tree').on_attach,
    })

    -- Grey out hidden files (dotfiles)
    vim.api.nvim_set_hl(0, 'NvimTreeHiddenFileHL', { link = 'Comment' })
    vim.api.nvim_set_hl(0, 'NvimTreeHiddenFolderHL', { link = 'Comment' })

    -- Tree open/close is decided by wokamark (should_open_tree); this
    -- config only executes the open when asked. Also open when a tree
    -- buffer was restored by a wokamark session but has no window yet
    -- (bare `nvim` startup with a restored workspace).
    local has_tree_buf = vim.fn.bufexists('NvimTree_1') == 1
    if require('wokamark').should_open_tree() or has_tree_buf then
      -- Remove uninitialized tree buffers restored from a session
      -- (name NvimTree_%d but ft not NvimTree) so the real tree builds
      -- fresh instead of being shadowed.
      for _, b in ipairs(vim.api.nvim_list_bufs()) do
        local name = vim.api.nvim_buf_get_name(b)
        if vim.bo[b].filetype ~= 'NvimTree' and name:match('NvimTree_%d+$') and vim.api.nvim_buf_is_loaded(b) then
          pcall(vim.api.nvim_buf_delete, b, { force = true })
        end
      end
      vim.cmd('NvimTreeOpen')
      -- Root at the startup dir when a session restore may have drifted;
      -- bare startup (no startup_dir) leaves the restored root alone.
      -- Synchronous: a scheduled change_root could fire while the user is
      -- switching windows and visibly yank the tree elsewhere.
      if vim.g.startup_dir then
        pcall(function()
          vim.cmd('cd ' .. vim.fn.fnameescape(vim.g.startup_dir))
        end)
        local ok, api = pcall(require, 'nvim-tree.api')
        if ok then
          pcall(api.tree.change_root, vim.g.startup_dir)
        end
      end
      -- Re-render a session-restored tree that may be empty
      vim.schedule(function()
        if vim.fn.exists(':NvimTreeRefresh') == 2 then
          pcall(function()
            vim.cmd('NvimTreeRefresh')
          end)
        end
      end)
      -- Focus the edit window, not the tree
      for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if
          vim.api.nvim_win_get_config(w).relative == ''
          and vim.bo[vim.api.nvim_win_get_buf(w)].filetype ~= 'NvimTree'
        then
          vim.api.nvim_set_current_win(w)
          break
        end
      end
      -- Replace dir-arg buffers (empty shells named after a directory)
      -- with No Name; delete hidden ones. File buffers are untouched.
      for _, b in ipairs(vim.api.nvim_list_bufs()) do
        local n = vim.api.nvim_buf_get_name(b)
        if n ~= '' and vim.fn.isdirectory(n) == 1 and vim.bo[b].modified == false then
          local shown = false
          for _, w in ipairs(vim.api.nvim_list_wins()) do
            if vim.api.nvim_win_get_buf(w) == b then
              shown = true
              vim.api.nvim_set_current_win(w)
              vim.cmd('enew')
              break
            end
          end
          local bb = b
          vim.schedule(function()
            if vim.api.nvim_buf_is_valid(bb) and vim.bo[bb].modified == false then
              pcall(vim.api.nvim_buf_delete, bb, { force = true })
            end
          end)
        end
      end
    end
  end,
}
