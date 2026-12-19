--   vi: tw=100
-- lua/plugins/nvim-surround.lua @ Leonardo Valeri Manera 2026

vim.g.nvim_surround_no_visual_mappings = true

require("nvim-surround").setup()

vim.keymap.set("x", "gs", "<Plug>(nvim-surround-visual)", {
    desc = "Add a surrounding pair around a visual selection",
})
vim.keymap.set("x", "gS", "<Plug>(nvim-surround-visual-line)", {
    desc = "Add a surrounding pair around a visual selection, on new lines",
})
