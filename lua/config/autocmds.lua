-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Don't screw up folds when inserting text that might affect folds, until leaving insert mode.
-- Foldmethod is local to the window. Protect against screwing up folding when switching between
-- windows.

local opt_local = vim.opt_local
-- local cmd = vim.cmd
local fn = vim.fn
local g = vim.g
local w = vim.w
local autocmd = vim.api.nvim_create_autocmd
local function augroup(name)
  return vim.api.nvim_create_augroup("nvconfig_" .. name, { clear = true })
end

local nviFoldInsert = augroup("FoldInsert")
autocmd("InsertEnter", {
  desc = "Set fold method to manual upon entering Insert",
  group = nviFoldInsert,
  callback = function()
    if w.last_fdm == nil then
      w.last_fdm = w.foldmethod
      w.foldmethod = "manual"
    end
  end,
})
autocmd({ "InsertLeave", "WinLeave" }, {
  desc = "Set fold method back upon leaving Insert or the window",
  group = nviFoldInsert,
  callback = function()
    if w.last_fdm ~= nil then
      w.foldmethod = w.last_fdm
      w.last_fdm = nil
    end
  end,
})

-- Toggle cursor line/column highlight only for the active window
local nviCursorHighlight = augroup("CursorHighlight")
autocmd("WinLeave", {
  desc = "Disable cursor highlight upon leaving the window",
  group = nviCursorHighlight,
  callback = function()
    opt_local.cursorline = false
    opt_local.cursorcolumn = false
  end,
})
autocmd("WinEnter", {
  desc = "Enable cursor highlight upon entering the window",
  group = nviCursorHighlight,
  callback = function()
    opt_local.cursorline = true
    opt_local.cursorcolumn = true
  end,
})

-- Generic function to check if a buffer is backed by a file
g.skipbuffer_filetypes = { "Undotree" }
local buffer_has_file_check = function()
  if fn.empty(vim.bo.buftype) == 0 then
    -- Special buffer type
    return false
  elseif vim.tbl_count(g.skipbuffer_filetypes) > 0 and vim.tbl_contains(g.skipbuffer_filetypes, vim.bo.filetype) then
    -- Check against filetype list
    return false
  elseif vim.api.nvim_eval("match(expand('%:p'), '[')") >= 0 or vim.api.nvim_eval("match(expand('%:p'), ']')") >= 0 then
    -- Check for [ and ] that would break other comparisons
    return false
  elseif fn.empty(fn.expand([[%:p:h]])) == 1 then
    -- Check for an empty path
    return false
  elseif fn.filereadable(fn.fnameescape(fn.expand(fn.expand([[%:p]])))) == 0 then
    return false
  else
    return true
  end
end

-- Undo file automation
autocmd({ "BufWritePost", "BufWinEnter" }, {
  desc = "Enable undo file for file-backed buffers",
  group = augroup("UndoFile"),
  pattern = "?*",
  callback = function()
    if buffer_has_file_check() then
      opt_local.undofile = true
    end
  end,
})

-- View file automation
g.skipview_files = {}
local buffer_make_view_check = function()
  if buffer_has_file_check() then
    return false
  elseif fn.empty(vim.env.TEMP) == 0 and string.find(fn.expand(fn.expand("%:p:h")), vim.env.TEMP) then
    return false
  elseif fn.empty(vim.env.TMP) == 0 and string.find(fn.expand(fn.expand("%:p:h")), vim.env.TMP) then
    return false
  elseif vim.tbl_count(g.skipview_files) > 0 and vim.tbl_contains(g.skipview_files, fn.expand(fn.expand("%"))) then
    return false
  else
    return true
  end
end
local nviAutoView = augroup("AutoView")
autocmd({ "BufWritePost", "BufLeave", "WinLeave", "FocusLost" }, {
  desc = "Create view file when writing the buffer or leaving it",
  group = nviAutoView,
  pattern = "?*",
  callback = function()
    if buffer_make_view_check() then
      vim.cmd.mkview()
    end
  end,
})
autocmd("BufWinEnter", {
  desc = "Load the view file when entering the window",
  group = nviAutoView,
  pattern = "?*",
  callback = function()
    if buffer_make_view_check() then
      vim.cmd.loadview({ mods = { emsg_silent = true } })
    end
  end,
})

-- VimL folding helper
autocmd("FileType", {
  desc = "Disable folding for certain Vim buffers",
  group = augroup("VimFold"),
  pattern = "vim",
  callback = function(event)
    if event.match:match("^%([Command Line]|option-window)$") then
      opt_local.nofoldenable = true
    end
  end,
})
