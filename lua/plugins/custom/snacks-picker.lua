-- plugins/custom/snacks-picker.lua — snacks picker entry points
-- Thin wrappers so plugin-keymaps.lua only declares the mappings.

local M = {}

function M.files()
  require('snacks.picker').files()
end

function M.buffers()
  require('snacks.picker').buffers()
end

function M.grep()
  require('snacks.picker').grep()
end

-- Directories below the cwd; confirming one cds there and opens the tree.
function M.dirs()
  require('snacks.picker').pick({
    title = 'Open directory',
    finder = function(_, ctx)
      local items = {}
      local out = vim.fn.systemlist({
        'fd', '--type', 'd', '--hidden', '--color', 'never',
        '--exclude', '.git',
        '--exclude', 'node_modules',
        '--exclude', 'target',
        '--exclude', '__pycache__',
      })
      for _, path in ipairs(out) do
        items[#items + 1] = { file = path, text = path }
      end
      return ctx.filter:filter(items)
    end,
    format = function(item)
      return { { item.text, 'Normal' } }
    end,
    confirm = function(picker, item)
      picker:close()
      if not item then return end
      vim.cmd('cd ' .. vim.fn.fnameescape(vim.fn.fnamemodify(item.file, ':p')))
      vim.cmd('NvimTreeOpen')
      vim.cmd('wincmd p')
    end,
  })
end

return M
