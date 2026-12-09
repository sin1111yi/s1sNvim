-- Run Git directly in a terminal so paths and exit codes do not depend
-- on the user's shell. Keep the output visible after the process exits.
local M = {}

function M.run()
  if vim.fn.executable('git') ~= 1 then
    vim.notify('Git is required to update the config', vim.log.levels.ERROR)
    return
  end

  vim.cmd('botright 12new')
  vim.bo.bufhidden = 'hide'
  local job = vim.fn.jobstart({
    'git',
    '-C',
    vim.fn.stdpath('config'),
    'pull',
    '--ff-only',
    'origin',
    'main',
  }, {
    term = true,
    on_exit = function(_, code)
      vim.schedule(function()
        if code == 0 then
          vim.notify('Config updated — restart nvim to apply', vim.log.levels.INFO)
        else
          vim.notify('Config pull failed (exit ' .. tostring(code) .. ')', vim.log.levels.ERROR)
        end
      end)
    end,
  })
  if job <= 0 then
    vim.notify('Could not start the config update', vim.log.levels.ERROR)
  end
  return job
end

return M
