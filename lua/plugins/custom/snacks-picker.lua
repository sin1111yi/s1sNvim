-- plugins/custom/snacks-picker.lua — snacks picker entry points
-- Thin wrappers used by the Snacks mapping module.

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

local function find_dirs(root, depth, hidden)
  if vim.fn.executable('fd') == 1 then
    local cmd = { 'fd', '--type', 'd', '--color', 'never', '--max-depth', tostring(depth) }
    if hidden then
      table.insert(cmd, '--hidden')
    end
    for _, e in ipairs(DIRS_EXCLUDE) do
      vim.list_extend(cmd, { '--exclude', e })
    end
    vim.list_extend(cmd, { '.', root })
    local paths = vim.fn.systemlist(cmd)
    if vim.v.shell_error == 0 then
      return paths
    end
  end

  -- Neovim can enumerate directories when fd is missing or fails.
  -- Do not follow links; apply the same depth/hidden/exclude limits.
  local excluded = {}
  for _, name in ipairs(DIRS_EXCLUDE) do
    excluded[name] = true
  end
  local function allowed(path)
    local name = vim.fs.basename(path)
    return not excluded[name] and (hidden or name:sub(1, 1) ~= '.')
  end
  local paths = {}
  for path, kind in vim.fs.dir(root, { depth = depth, skip = allowed }) do
    if kind == 'directory' and allowed(path) then
      paths[#paths + 1] = vim.fs.joinpath(root, path)
    end
  end
  return paths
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
        path = vim.fs.normalize(path)
        if path == '' or seen[path] then
          return
        end
        seen[path] = true
        items[#items + 1] = { file = path, text = vim.fs.normalize(vim.fn.fnamemodify(path, ':~')) }
      end

      add(home)
      add(cwd)
      for _, pass in ipairs({ { cwd, 6, true }, { home, 3, false } }) do
        for _, path in ipairs(find_dirs(pass[1], pass[2], pass[3])) do
          add(path)
        end
      end

      table.sort(items, function(a, b)
        local da = select(2, a.text:gsub('/', ''))
        local db = select(2, b.text:gsub('/', ''))
        if da ~= db then
          return da < db
        end
        return a.text < b.text
      end)

      return ctx.filter:filter(items)
    end,
    format = function(item)
      return { { item.text, 'Normal' } }
    end,
    confirm = function(picker, item)
      picker:close()
      if not item then
        return
      end
      vim.cmd('cd ' .. vim.fn.fnameescape(item.file))
      local tree = require('nvim-tree.api').tree
      tree.open({ path = item.file })
      tree.change_root(item.file)
      vim.cmd('wincmd p')
    end,
  })
end

return M
