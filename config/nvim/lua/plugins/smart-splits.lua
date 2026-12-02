-- Ctrl+hjkl moves between nvim splits and, at the edge, into the next WezTerm
-- pane. The plugin sets the IS_NVIM user var that wezterm.lua checks.
return {
  "mrjones2014/smart-splits.nvim",
  lazy = false, -- must load at startup so IS_NVIM is set before the first keypress
  config = function()
    local ss = require("smart-splits")
    ss.setup({ move = { at_edge = "stop" } })
    vim.keymap.set("n", "<C-h>", ss.move_cursor_left)
    vim.keymap.set("n", "<C-j>", ss.move_cursor_down)
    vim.keymap.set("n", "<C-k>", ss.move_cursor_up)
    vim.keymap.set("n", "<C-l>", ss.move_cursor_right)
  end,
}
