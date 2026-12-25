return {
  {
    -- match-up is a plugin that lets you highlight, navigate, and operate function
    -- sets of matching text. It extends vim's % key to language-specific words
    -- instead of just single characters.
    "andymass/vim-matchup",
    lazy = false,
    init = function()
      -- delete sorround (ds%) change surrounding (cs%) maps
      vim.g.matchup_surround_enabled = 1
      -- include traditional regex for objects treesitter doesn't support
      vim.g.matchup_treesitter_include_match_words = true
      -- include quotes
      vim.g.matchup_treesitter_enable_quotes = true
    end,
  },
}
