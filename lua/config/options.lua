-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
local o = vim.o
local g = vim.g
local cmd = vim.cmd

-- LazyVim options

-- Setup for PWSH on windows
if vim.fn.has("windows") and vim.fn.executable("pwsh") then
  LazyVim.terminal.setup("pwsh")
end

o.autochdir = true -- Automatically change CWD
o.backspace = "indent,eol,nostop" -- Backspace like normal apps
o.breakindent = true -- Every wrapped line will continue visually indented
o.breakindentopt = "sbr" -- Show the break character before a wrapped line
opt.completeopt:append({ "longest" }) -- Only insert the longest common text
o.concealcursor = "nc" -- Conceal cursor line text also in mormal mode and incsearch
o.cursorcolumn = true -- Always show cursor column
opt.diffopt:append({ "vertical" }) -- Vertical diff by default
opt.display:append({ "uhex" }) -- Show unprintable characters as <xxx>
opt.fileformats = { "unix", "dos", "mac" } -- File type order
opt.fillchars = { fold = "-" } -- fold highlight
o.foldcolumn = "2" -- Always display a 2-character fold column
o.foldmethod = "syntax" -- Fold with syntax by default
o.foldlevelstart = 99 -- Start with all folds open
opt.formatoptions:append({ "1" }) -- If possible, break a line before a 1-letter word
opt.listchars = { tab = "→ ", trail = "·", extends = "…", precedes = "…", nbsp = "=" }
opt.matchpairs:append({ "<:>" }) -- Add <> to hightlighted matches
opt.mouse:append({ "r" }) -- Mouse support onprompts as well
o.mousehide = true -- Hide the mouse while typing
o.numberwidth = 2 -- Minimum Number column width is 1 digit + space
o.report = 0 -- : commands always show changed line count
opt.shada = { "!", "'1000", "<1000", "f1", "h", "s250" } -- My Big Fat Shada File
opt.shortmess:append({ a = True }) -- Set abbreviation options for prompts
-- CFltToO from defaults
-- cIW from LazyVim
o.showbreak = "…" -- Linebreaks and other metatextual characters
o.showmatch = true -- Highlight matching paretheses
o.showfulltag = true -- Show full tags when doing search completion
o.showtabline = 2 -- Always show tab line
o.spelllang = "en,en_gb,it"
opt.switchbuf = { "useopen", "usetab" } -- Allow changing windows/tabs for quickfix/:sb/etc
o.titlestring = [[%f\]] .. [[%h%m%r%w]] -- File name & flags
o.titlestring = o.titlestring .. [[ | %{substitute(getcwd(), $HOME, '~', '')}]] -- Working directory
o.updatetime = 100 -- Faster ASync updates
opt.viewoptions:remove({ "curdir" }) -- Don't save $CWD in the view file
o.visualbell = true -- Flash the screen instead of beeping
opt.virtualedit = { "block", "onemore" } -- Virtual edit in VBlock mode, and one past the end
o.whichwrap = "b,s,<,>,h,l,~,[,]" -- Make left & right movements wrap around lines always

-- Force OSC 52 clipboard provider for TUI SSH sessions
-- if (vim.env.SSH_TTY ~= nil) and (vim.env.SSH_TTY ~= "") then
--   g.clipboard = "osc52"
-- end

-- Try to set the language, fail silently
cmd.language({ args = { "en" }, mods = { emsg_silent = true } })
cmd.language({ args = { "en_GB" }, mods = { emsg_silent = true } })
cmd.language({ args = { "ctype", "C" }, mods = { emsg_silent = true } })
cmd.language({ args = { "time", "it" }, mods = { emsg_silent = true } })
cmd.language({ args = { "time", "it_IT" }, mods = { emsg_silent = true } })

-- Remove the how to remove mouse menu
cmd.aunmenu([[PopUp.How-to\ disable\ mouse]])
cmd.aunmenu([[PopUp.-1-]])
cmd.aunmenu([[PopUp.-2-]])

-- C
g.c_gnu = 1
g.c_space_errors = 1
g.ch_syntax_for_h = 1

-- LISP
g.lisp_rainbow = 1

-- Python
g.python_highlight_all = 1
