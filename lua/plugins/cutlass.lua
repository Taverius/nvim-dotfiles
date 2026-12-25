-- cutlass configuration
return {
  {
    "gbprod/cutlass.nvim",
    lazy = false,
    opts = {
      cut_key = "m", -- m is our yank-and-delete key
      override_del = true, -- Also override <DEL>
      exclude = {
        "ns",
        "nS", -- Don't affect s so that sneak/lightspeed can work
      },
      registers = {
        change = "c",
        delete = "d",
        select = "s",
      },
    },
    config = function(_, opts)
      require("cutlass").setup(opts)

      -- The above masks m (create mark) so map that to gm
      vim.keymap.set("n", "gm", "m", { desc = "Create Mark" })
    end,
  },
}
