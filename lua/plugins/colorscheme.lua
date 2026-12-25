-- Define and configure colorschemes
return {
  -- Disable LazyVim's provided colorschemes
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },
  {
    "AstroNvim/astrotheme",
    lazy = true,
    opts = {
      palette = "astromars", -- astrodark|astrolight|astromars
      background = {
        light = "astrolight",
        dark = "astromars",
      },
    },
  },
  {
    "Aejkatappaja/cendre",
    lazy = true,
    opts = {
      background = "medium",
      -- hard|medium|soft
      dim_inactive = true,
    },
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = true,
    build = ":CyberdreamBuildCache",
    opts = {
      cache = true,
      variant = "muted",
      saturation = 1,
      borderless_pickers = false,
      extensions = {
        base = true,
        default = true,
      },
    },
  },
  {
    "ember-theme/nvim",
    name = "ember",
    lazy = true,
    opts = {
      variant = "ember-soft",
      -- "ember" | "ember-soft" | "ember-light" | "ember-lighter"
      transparent_floats = nil, -- nil|false|true
    },
  },
  {
    "everviolet/nvim",
    name = "evergarden",
    lazy = true,
    opts = {
      theme = {
        variant = "winter", -- 'winter'|'fall'|'spring'|'summer'
        accent = "green",
      },
      editor = {
        float = {
          color = "mantle",
          solid_border = false,
        },
      },
      overrides = {},
      color_overrides = {},
    },
  },
  {
    "ellisonleao/gruvbox.nvim",
    lazy = true,
    opts = {
      contrast = "", -- empty or hard|soft
      dim_inactive = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      inverse = true,
      -- invert background for search, diffs, statuslines and errors
      overrides = {
        ["@lsp.type.errors"] = { undercurl = 1 },
        ["@lsp.type.hints"] = { undercurl = 1 },
        ["@lsp.type.warnings"] = { undercurl = 1 },
        ["@lsp.type.information"] = { undercurl = 1 },
      },
    },
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    build = ":KanagawaCompile",
    opts = {
      compile = true,
      theme = "dragon",
      background = {
        dark = "dragon",
        light = "lotus",
      },
      dimInactive = true,
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function(colors)
        local theme = colors.theme
        return {
          -- Transparent Floating Windows
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
          -- Save an hlgroup with dark background and dimmed foreground
          -- so that you can use it where your still want darker windows.
          -- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
          NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
          -- Popular plugins that open floats will link to NormalFloat by default;
          -- set their background accordingly if you wish to keep them dark and borderless
          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

          -- Darker Completion(Popup) Menus
          Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
          -- add `blend = vim.o.pumblend` to enable transparency
          PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
          PmenuSbar = { bg = theme.ui.bg_m1 },
          PmenuThumb = { bg = theme.ui.bg_p2 },

          -- LSP
          ["@lsp.type.errors"] = { undercurl = 1 },
          ["@lsp.type.hints"] = { undercurl = 1 },
          ["@lsp.type.warnings"] = { undercurl = 1 },
          ["@lsp.type.information"] = { undercurl = 1 },
        }
      end,
    },
  },
  {
    "thesimonho/kanagawa-paper",
    branch = "neovim",
    lazy = true,
    build = ":KanagawaPaperCache",
    opts = {
      cache = true,
      dim_inactive = true,
      -- adjust overall color balance for each theme [-1, 1]
      color_balance = {
        ink = { brightness = 0, saturation = 0 },
        canvas = { brightness = 0, saturation = 0 },
      },
      overrides = function(colors)
        return {
          ["@lsp.type.errors"] = { undercurl = 1 },
          ["@lsp.type.hints"] = { undercurl = 1 },
          ["@lsp.type.warnings"] = { undercurl = 1 },
          ["@lsp.type.information"] = { undercurl = 1 },
        }
      end,
    },
  },
  {
    "oskarnurm/koda.nvim",
    lazy = true,
    build = ":KodaFetch",
    opts = {
      theme = {
        dark = "moss", -- dark|moss
        light = "light", -- light|glade
      },
    },
  },
  {
    "wtfox/luna.nvim",
    lazy = true,
    opts = {
      accent = 1.0,
      plugins = {
        all = false,
        auto = true,
      },
    },
  },
  {
    "ramojus/mellifluous.nvim",
    lazy = true,
    opts = {
      colorset = "alduin",
      dim_inactive = true,
      -- mellifluous|alduin|mountain|tender|kanagawa-draon
      mellifluous = { neutral = true },
      flat_background = {
        line_numbers = true,
      },
    },
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = true,
    opts = {
      transparent = {
        float = true,
      },
      cursorline = {
        blend = 0.85,
      },
    },
  },
  {
    "uhs-robert/oasis.nvim",
    -- oasis-(moonlight|midnight|abyss|starlight|night|desert|sol|scorpion|
    -- canyon|dune|cactus|mirage|lagoon|luna|twilight|rose)
    lazy = false,
    priority = 1000,
    opts = {
      style = "sol",
      match_paren_bg = false,
      contrast = {
        min_ratio = 5.8,
        force_aaa = false,
      },
      highlight_overrides = {},
    },
  },
  {
    "olimorris/onedarkpro.nvim",
    -- onedark|onelight|onedark_vivid|onedark_dark|vaporwave
    lazy = true,
    build = ":OneDarkProCache",
    opts = {
      options = {
        cursorline = false,
        highlight_inactive_windows = true,
      },
      highlights = {
        ["@lsp.type.errors"] = { undercurl = 1 },
        ["@lsp.type.hints"] = { undercurl = 1 },
        ["@lsp.type.warnings"] = { undercurl = 1 },
        ["@lsp.type.information"] = { undercurl = 1 },
      },
    },
  },
  {
    "jpwol/thorn.nvim",
    lazy = true,
    opts = {
      -- on_highlights = function (hl, palette)
      --   hl."@lsp.type.errors".undercurl = true
      --   hl."@lsp.type.hints".undercurl = true
      --   hl."@lsp.type.warnings".undercurl = true
      --   hl."@lsp.type.information".undercurl = true
      -- end,
    },
  },
  {
    "ThorstenRhau/token",
    -- token-ultra|token-meridian|token-melange|token-flint|token-temper
    version = "*",
    lazy = true,
    build = ":TokenCompile",
    opts = {
      dim_inactive = true,
      plugins = {
        all = true,
      },
    },
  },
  {
    "vague-theme/vague.nvim",
    lazy = true,
    config = true,
  },

  {
    "uhs-robert/color-chameleon.nvim",
    lazy = false,
    priority = 900,
    enabled = false,
    opts = {
      default = "oasis",
      rules = {
        { path = "~/mnt/", colorscheme = "gruvbox" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "oasis-sol",
    },
  },
}
