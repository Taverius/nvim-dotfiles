--   vi: tw=100
-- lua/plugins/leap.lua @ Leonardo Valeri Manera 2025

-- Defaults
vim.keymap.set({'n', 'x', 'o'}, 's', '<Plug>(leap)')
vim.keymap.set('n',             'S', '<Plug>(leap-from-window)')

-- Exclusive mode
vim.keymap.set({'x', 'o'},      'x', '<Plug>(leap-forward-till)')
vim.keymap.set({'x', 'o'},      'X', '<Plug>(leap-backward-till)')

-- Remote operations
vim.keymap.set({'n', 'o'}, 'gs', function ()
  require('leap.remote').action {
    -- Automatically enter Visual mode when coming from Normal.
    input = vim.fn.mode(true):match('o') and '' or 'v'
  }
end)
-- Forced linewise version (`gS{leap}jjy`):
vim.keymap.set({'n', 'o'}, 'gS', function ()
  require('leap.remote').action { input = 'V' }
end)

-- Treesitter node selection
vim.keymap.set({'x', 'o'}, 'R',  function ()
  require('leap.treesitter').select {
    opts = require('leap.user').with_traversal_keys('R', 'r')
  }
end)

-- Recommended options
-- Highly recommended: define a preview filter to reduce visual noise
-- and the blinking effect after the first keypress
-- (`:h leap.opts.preview`). You can still target any visible
-- positions if needed, but you can define what is considered an
-- exceptional case.
-- Exclude whitespace and the middle of alphabetic words from preview:
--   foobar[baaz] = quux
--   ^----^^^--^^-^-^--^
require('leap').opts.preview = function (ch0, ch1, ch2)
  return not (
    ch1:match('%s')
    or (ch0:match('%a') and ch1:match('%a') and ch2:match('%a'))
  )
end

-- Define equivalence classes for brackets and quotes, in addition to
-- the default whitespace group:
require('leap').opts.equivalence_classes = {
  ' \t\r\n', '([{', ')]}', '\'"`'
}

-- Use the traversal keys to repeat the previous motion without
-- explicitly invoking Leap:
require('leap.user').set_repeat_keys('<enter>', '<backspace>')

-- Which-key/Legendary registrations
-- Normal-mode maps
require("which-key").add({
    { "s", desc = "Search" },
    { "S", desc = "Search other windows" },
    { "gs", desc = "Search remote (Visual)" },
    { "gS", desc = "Search remote (linewise)" },
})
-- Visual-mode maps
require("which-key").add({
    {
      mode = { "v" },
      { "s", desc = "Search" },
      { "x", desc = "Select until forward" },
      { "X", desc = "Search until backward" },
      { "R", desc = "Search Treesitter nodes" },
    },
})
-- Operator-mode maps
require("which-key").add({
    {
      mode = { "o" },
      { "s", desc = "Search" },
      { "x", desc = "Select until forward" },
      { "X", desc = "Search until backward" },
      { "gs", desc = "Search remote (Visual)" },
      { "gS", desc = "Search remote (linewise)" },
      { "R", desc = "Search Treesitter nodes" },
    },
})

-- Replace flit.nvim with experimental `inputlen` mode
do
  -- Return an argument table for `leap()`, tailored for f/t-motions.
  local function as_ft (key_specific_args)
    local common_args = {
      inputlen = 1,
      inclusive = true,
      -- To limit search scope to the current line:
      -- pattern = function (pat) return '\\%.l'..pat end,
      opts = {
        labels = '',  -- force autojump
        safe_labels = vim.fn.mode(1):match'[no]' and '' or nil,  -- [1]
      },
    }
    return vim.tbl_deep_extend('keep', common_args, key_specific_args)
  end

  local clever = require('leap.user').with_traversal_keys        -- [2]
  local clever_f = clever('f', 'F')
  local clever_t = clever('t', 'T')

  for key, key_specific_args in pairs {
    f = { opts = clever_f, },
    F = { backward = true, opts = clever_f },
    t = { offset = -1, opts = clever_t },
    T = { backward = true, offset = 1, opts = clever_t },
  } do
    vim.keymap.set({'n', 'x', 'o'}, key, function ()
      require('leap').leap(as_ft(key_specific_args))
    end)
  end
end

-- Which-key/Legendary registrations
-- Normal-mode maps
require("which-key").add({
    { "f", desc = "Search forward including" },
    { "F", desc = "Search backward including" },
    { "t", desc = "Search forward until" },
    { "T", desc = "Search backward until" },
})
-- Visual-mode maps
require("which-key").add({
    {
      mode = { "v" },
      { "f", desc = "Search forward including" },
      { "F", desc = "Search backward including" },
      { "t", desc = "Search forward until" },
      { "T", desc = "Search backward until" },
    },
})
-- Operator-mode maps
require("which-key").add({
    {
      mode = { "o" },
      { "f", desc = "Search forward including" },
      { "F", desc = "Search backward including" },
      { "t", desc = "Search forward until" },
      { "T", desc = "Search backward until" },
    },
})
