-- Include installed plugin APIs when editing this Neovim configuration.
local M = {}

---@return string[]
function M.library()
  local paths = { vim.env.VIMRUNTIME .. '/lua' }
  for _, plugin in pairs(require('lazy.core.config').plugins) do
    local path = plugin.dir .. '/lua'
    if vim.uv.fs_stat(path) then
      paths[#paths + 1] = path
    end
  end
  table.sort(paths)
  return paths
end

---@param client vim.lsp.Client
function M.on_init(client)
  local root = client.root_dir
  if not root then
    return
  end
  local function normalize(path)
    path = vim.fs.normalize(path):gsub('\\', '/'):gsub('/$', '')
    return vim.fn.has('win32') == 1 and path:lower() or path
  end
  if normalize(root) ~= normalize(vim.fn.stdpath('config')) then
    return
  end
  client.settings = vim.tbl_deep_extend('force', client.settings, {
    Lua = { workspace = { library = M.library() } },
  })
  client:notify('workspace/didChangeConfiguration', { settings = client.settings })
end

return M
