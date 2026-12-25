-- configuration for all parts of nvim-mini
return {
  {
    "nvim-mini/mini.align",
    version = "*",
    config = true,
    keys = {
      { "ga", mode = { "n", "x" } },
      { "gA", mode = { "n", "x" } },
    },
  },
  {
    "nvim-mini/mini.bracketed",
    version = "*",
    lazy = false,
    opts = {
      buffer = { suffix = "" }, -- LazyVim bufferline
      comment = { suffix = "" }, -- Treesitter
      diagnostic = { suffix = "" }, -- LazyVim
      file = { suffix = "" }, -- Treesitter
      quickfix = { suffix = "" }, -- LazyVim
      treesitter = { suffix = "" }, -- we have enough ts bindings
      window = { suffix = "s" }, -- w is in use for warnings, so use s for split
    },
  },
  {
    -- work with trailing whitespace
    "nvim-mini/mini.trailspace",
    version = "*",
    lazy = false,
    config = function(_, opts)
      require("mini.trailspace").setup(opts)

      local autocmd = vim.api.nvim_create_autocmd
      local function augroup(name)
        return vim.api.nvim_create_augroup("mini.trailspace_" .. name, { clear = true })
      end
      -- Automatically disable trailspace when needed
      local disable_be_ft = { "snacks_dashboard" }
      autocmd("BufEnter", {
        desc = "Disable mini.trailspace in given filetypes",
        group = augroup("BufEnterFileTypeDisable"),
        once = true,
        callback = function(args)
          if vim.fn.match(disable_be_ft, vim.bo[args.buf].filetype) then
            vim.b[args.buf].minitrailspace_disable = true
            MiniTrailspace.unhighlight()
          end
        end,
      })
      -- Automatically delete trailing space for python
      autocmd("FileType", {
        desc = "Setup automatic removal of trailing whitespace in Python files",
        group = augroup("Python"),
        pattern = "python",
        callback = function(args)
          autocmd({ "BufWritePre", "FileWritePre", "FileAppendPre", "FilterWritePre" }, {
            desc = "Automatically strip trailing whitespace on write",
            group = augroup("PythonTWStrip"),
            buf = args.buf,
            callback = function()
              MiniTrailspace.trim()
            end,
          })
        end,
      })
    end,
  },
}
