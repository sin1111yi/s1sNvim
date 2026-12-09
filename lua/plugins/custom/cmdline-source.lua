-- Keep cmp-cmdline's command/option handling, but let Neovim own path edits.
-- Its prefix heuristic and extra backslash escaping corrupt Windows paths.
local M = {}
local path_types = { file = true, file_in_path = true, dir = true, dir_in_path = true }

function M.new()
  local upstream = require('cmp_cmdline').new()
  local source = {}

  function source:get_keyword_pattern()
    return upstream:get_keyword_pattern()
  end

  function source:get_position_encoding_kind()
    return 'utf-8'
  end

  function source:get_trigger_characters()
    return { ' ', '.', '#', '-', '/', '\\' }
  end

  function source:complete(params, callback)
    local before = params.context.cursor_before_line
    if not path_types[vim.fn.getcompletiontype(before)] then
      return upstream:complete(params, callback)
    end

    -- Neovim identifies the path span, including escaped spaces, after modifiers.
    -- Only use it while this request still describes the active command line.
    if vim.fn.getcmdtype() ~= ':' or vim.fn.getcmdline():sub(1, vim.fn.getcmdpos() - 1) ~= before then
      return callback({ items = {}, isIncomplete = true })
    end
    local pattern = vim.fn.getcmdcomplpat()
    if before:sub(#before - #pattern + 1) ~= pattern then
      return callback({ items = {}, isIncomplete = true })
    end

    local items = {}
    local kinds = require('cmp').lsp.CompletionItemKind
    for _, word in ipairs(vim.fn.getcompletion(before, 'cmdline')) do
      word = type(word) == 'table' and word.word or word
      -- Native Windows results use backslashes even for slash-style input.
      if vim.fn.has('win32') == 1 and pattern:find('/', 1, true) and not pattern:find('\\', 1, true) then
        word = word:gsub('\\', '/')
      end
      items[#items + 1] = {
        label = word,
        kind = word:match('[/\\]$') and kinds.Folder or kinds.File,
        textEdit = {
          newText = vim.fn.fnameescape(word),
          range = {
            start = { line = params.context.cursor.line, character = #before - #pattern },
            ['end'] = { line = params.context.cursor.line, character = #before },
          },
        },
      }
    end
    -- Do not merge results from earlier paths or reuse their replacement range.
    callback({ items = items, isIncomplete = true })
  end

  return source
end

return M
