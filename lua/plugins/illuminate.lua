-- plugins/illuminate.lua — Highlight word under cursor across the buffer (lazy spec)
-- VeryLazy (equivalent to old UIEnter).
-- Shows every occurrence of the word under the cursor (no LSP needed).

return {
  'RRethy/vim-illuminate',
  event = 'VeryLazy',
  config = function()
    require('illuminate').configure({
      delay = 120, -- ms after cursor stops before highlighting
      under_cursor = false, -- don't highlight the word under the cursor itself
      filetypes_denylist = {
        'NvimTree',
        'help',
        'terms',
        'terms_title',
        'terms_shade',
        'terms_manager',
        'TelescopePrompt',
        'alpha',
        'dashboard',
        'lazy',
        'mason',
        'checkhealth',
      },
    })
  end,
}
