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

-- Skipped when listing directories: dependency trees and app data that are
-- never jump targets.
local DIRS_EXCLUDE = {
  '.git',
  'node_modules',
  'target',
  '__pycache__',
  '.venv',
  'venv',
  'site-packages',
  '.cache',
  '.cargo',
  '.rustup',
  '.npm',
  '.bun',
  '.vscode-server',
  '.local',
}

local function fd_dirs(root, depth, hidden)
  local cmd = { 'fd', '--type', 'd', '--color', 'never', '--max-depth', tostring(depth) }
  if hidden then
    table.insert(cmd, '--hidden')
  end
  for _, e in ipairs(DIRS_EXCLUDE) do
    vim.list_extend(cmd, { '--exclude', e })
  end
  vim.list_extend(cmd, { '.', root })
  return vim.fn.systemlist(cmd)
end

-- Directories to jump to. Two passes so one key covers both cases: the cwd
-- tree deep and hidden-inclusive (project internals), the home tree shallow
-- and hidden-free (cross-project jumps). Shallow results sort first, so
-- project roots sit above their own subdirectories.
function M.dirs()
  require('snacks.picker').pick({
    title = 'Open directory',
    finder = function(_, ctx)
      local home = vim.fn.expand('~')
      local cwd = vim.fn.getcwd()
      local seen, items = {}, {}

      local function add(path)
        path = path:gsub('/+$', '')
        if path == '' or seen[path] then return end
        seen[path] = true
        items[#items + 1] = { file = path, text = vim.fn.fnamemodify(path, ':~') }
      end

      add(home)
      for _, pass in ipairs({ { cwd, 6, true }, { home, 3, false } }) do
        for _, path in ipairs(fd_dirs(pass[1], pass[2], pass[3])) do
          add(path)
        end
      end

      table.sort(items, function(a, b)
        local da = select(2, a.text:gsub('/', ''))
        local db = select(2, b.text:gsub('/', ''))
        if da ~= db then return da < db end
        return a.text < b.text
      end)

      return ctx.filter:filter(items)
    end,
    format = function(item)
      return { { item.text, 'Normal' } }
    end,
    confirm = function(picker, item)
      picker:close()
      if not item then return end
      vim.cmd('cd ' .. vim.fn.fnameescape(item.file))
      vim.cmd('NvimTreeOpen')
      vim.cmd('wincmd p')
    end,
  })
end

return M
