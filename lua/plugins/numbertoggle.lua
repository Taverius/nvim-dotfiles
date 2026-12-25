-- ui plugins
return {
  "sitiom/nvim-numbertoggle",
  event = {
    "BufEnter",
    "FocusGained",
    "InsertLeave",
    "CmdlineLeave",
    "WinEnter",
    "BufLeave",
    "FocusLost",
    "InsertEnter",
    "CmdlineEnter",
    "WinLeave",
  },
}
