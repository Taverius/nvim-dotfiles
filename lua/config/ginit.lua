-- Really don't want to mess with VimScript if I can help it.
-- THis file is loaded by ginit.vim as this is the most robust way to do so.

local o = vim.o
local g = vim.g
-- local has = vim.fn.has
local cmd = vim.cmd
local map = vim.keymap.set

-- Basic window size
o.lines = 999
o.columns = 120

o.termguicolors = true

-- Fix key mapping issues for GUI
-- map("i", "<S-Insert>", "<C-R>+", { silent = true })
-- map("c", "<S-Insert>", "<C-R>+", { silent = true })
-- map("n", "<C-6>", "<C-^>", { silent = true })

-- Set the font
local font_family = "BlexMono_Nerd_Font"
local font_size = 12
if g.neovide then
  -- Neovide font
  o.guifont = font_family .. ":h" .. font_size
elseif g.GuiLoaded then
  -- Neovim-QT font
  cmd("GuiFont! " .. font_family .. ":h" .. font_size)
else
  -- Generic GUI font
  o.guifont = font_family .. ":h" .. font_size
end

-- Neovide options
if g.neovide then
  -- Scale font with CTRL -/=, reset with CTRL +
  g.neovide_scale_factor = 1.0
  local scale_delta = 1.25
  local change_scale_factor = function(delta)
    g.neovide_scale_factor = g.neovide_scale_factor * delta
  end
  map("n", "<C-=>", function()
    change_scale_factor(scale_delta)
  end, { desc = "Increase Font scale." })
  map("n", "<C-->", function()
    change_scale_factor(1 / scale_delta)
  end, { desc = "Decrease Font scale." })
  map("n", "<C-+>", function()
    g.neovide_scale_factor = 1.0
  end, { desc = "Reset Font scale." })

  -- Set Title Bar Colours to theme (Windows only)
  -- if g.neovide_title_background_color then
  g.neovide_title_background_color =
    string.format("%x", vim.api.nvim_get_hl(0, { id = vim.api.nvim_get_hl_id_by_name("Normal") }).bg)
  g.neovide_title_text_color =
    string.format("%x", vim.api.nvim_get_hl(0, { id = vim.api.nvim_get_hl_id_by_name("Normal") }).fg)
  g.neovide_corner_preference = "round_small"
  -- end

  -- Hide mouse while typing
  g.neovide_hide_mouse_when_typing = true

  -- 5 Hz while idle
  g.neovide_refresh_rate_idle = 5
end

-- To check if neovim-qt is running, use `exists('g:GuiLoaded')`,
-- see https://github.com/equalsraf/neovim-qt/issues/219
if g.GuiLoaded then
  -- Do ligatures
  cmd.GuiRenderLigatures("1")

  -- Adaptive colours/theme
  cmd.GuiAdaptiveColor("1")
  cmd.GuiAdaptiveStyle("Fusion")

  -- Text Tabline & Menu
  cmd.GuiTabline("0")
  cmd.GuiPopupmenu("0")
end
