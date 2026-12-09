-- nvim-cmp custom insert and command-line mappings.
local M = {}

M.opts = {
  ['<Tab>'] = function(cmp)
    return cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif require('luasnip').expand_or_jumpable() then
        require('luasnip').expand_or_jump()
      else
        fallback()
      end
    end, { 'i', 's' })
  end,
  ['<S-Tab>'] = function(cmp)
    return cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif require('luasnip').jumpable(-1) then
        require('luasnip').jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' })
  end,
  ['<CR>'] = function(cmp)
    return cmp.mapping.confirm({ select = true })
  end,
  ['<C-d>'] = function(cmp)
    return cmp.mapping.scroll_docs(-4)
  end,
  ['<C-f>'] = function(cmp)
    return cmp.mapping.scroll_docs(4)
  end,
}

function M.insert(cmp)
  local mappings = {}
  for lhs, build in pairs(M.opts) do
    mappings[lhs] = build(cmp)
  end
  return cmp.mapping.preset.insert(mappings)
end

function M.cmdline(cmp)
  return cmp.mapping.preset.cmdline()
end

return M
