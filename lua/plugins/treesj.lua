return {
  "Wansmer/treesj",
  opts = {
    use_default_mappings = false,
  },
  config = function(opts)
    require("treesj").setup(opts)
  end,
  keys = {
    {
      "gS",
      function()
        local langs = require("treesj.langs")["presets"]
        if langs[vim.bo.filetype] then
          require("treesj").toggle()
        else
          require("mini.splitjoin").toggle()
        end
      end,
      mode = { "n", "v" },
      desc = "Split or Join code block",
    },
  },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    {
      "nvim-mini/mini.splitjoin",
      version = "*",
      opts = {
        mappings = {
          toggle = "",
        },
      },
    },
  },
}
