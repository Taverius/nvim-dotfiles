-- shows unicode/vim digraph/emoji/html entity under cursor
return {
  {
    "tpope/vim-characterize",
    keys = {
      { "n", "<leader>=u", "<Plug>(characterize)", { remap = true, desc = "Characterize" } },
    },
  },
}
