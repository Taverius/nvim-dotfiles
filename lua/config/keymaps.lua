-- config/lua/keymaps.lua @ Leonardo Valeri Manera 2026

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- local opt = vim.opt
-- local opt_local = vim.opt_local
local bo = vim.bo
local wo = vim.wo
-- local g = vim.g
local w = vim.w
-- local fn = vim.fn
local cmd = vim.cmd
local map = vim.keymap.set
-- local unmap = vim.keymap.del

-- bind ; to :, and ;; to ;
map({ "n", "v" }, ";;", ";", { silent = true })
map({ "n", "v" }, ";", ":")
map({ "n", "v" }, "<M-;>", ";")
map({ "n", "v" }, "q;", "q:")

-- Crlt-C -> ESC
map("i", "<C-c>", "<ESC>")

-- Shift-Enter -> ESC
map({ "n", "v", "o" }, "<S-CR>", "<ESC>")

-- \ clears the search pattern
map("n", [[\]], cmd.noh, { desc = "Clear search highlight" })

-- Pressing an 'enter visual mode' key while in visual mode changes mode.
map("v", "<C-V>", [[<ESC>`<<C-v>`>]])
map("v", "V", [[<ESC>`<V`>]])
map("v", "v", [[<ESC>`<v`>]])

-- Spelling
local my_lang_codes = { "en_gb", "it", "en_gb,it" }
map("n", "<leader>=l", function()
  local next = next
  if not wo.spell or next(my_lang_codes) == nil then
    return
  end
  w.spllng_idx, bo.spelllang = next(my_lang_codes, w.spllng_idx)
  if w.spllng_idx >= #my_lang_codes then
    w.spllng_idx = 0
  end
  print("Language: " .. vim.o.spelllang)
end, { desc = "Change spelling language" })

-- Remove the ^M when the encoding gets messed up
map("n", "<leader>=m", [[mmHmt:%s/<C-V><CR>//ge<CR>'tzt'm]], {
  silent = true,
  desc = "Clear ^M from wrong encoding",
})

-- <leader>=s -> show syntax group under cursor
map("n", "<Leader>=s", function()
  print(vim.api.nvim_eval([[join(map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")'), '/')]]))
end, { desc = "Show syntax group under cursor" })

-- vim-characterize
map("n", "<leader>=u", "<Plug>(characterize)", { remap = true, desc = "Characterize" })

-- which-key additions
local wk = require("which-key")
wk.add({
  { "<leader>K", icon = { icon = "󰞋", color = "yellow", hl = "Normal" } },
  { "<leader>=", group = "utilities", icon = { icon = "⚡", color = "green", hl = "Normal" } },
  { "<leader>h", group = "haunt", icon = { icon = "󱙝", color = "purple", hl = "Normal" } },
})

Snacks.toggle.option("list", { name = "Whitespace (list)" }):map("<leader>uW")
