return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- extend treesiter
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "awk",
        "caddy",
        "cmake",
        "css",
        "csv",
        "desktop",
        "dockerfile",
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitcommit",
        "ini",
        "jq",
        "make",
        "nginx",
        "nix",
        "nu",
        "powershell",
        "ssh_config",
        "todotxt",
        "udev",
      })
    end,
  },
}
