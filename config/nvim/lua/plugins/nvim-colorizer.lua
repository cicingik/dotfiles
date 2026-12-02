return {
  {
    "catgoose/nvim-colorizer.lua", -- highlighter colour code (maintained fork of norcalli's)
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      filetypes = { "*" },
      user_default_options = { mode = "background" },
    },
  },
  {
    "m00qek/baleia.nvim", -- ANSI colours in buffers (replaces unmaintained norcalli/nvim-terminal.lua)
    version = "*",
    ft = "terminal",
    config = function()
      -- highlight only; stripping the codes would modify the file's text
      local baleia = require("baleia").setup({ strip_ansi_codes = false })
      local function colorize(buf)
        baleia.once(buf) -- existing lines
        baleia.automatically(buf) -- lines added later
      end
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("baleia_terminal", { clear = true }),
        pattern = "terminal",
        callback = function(ev)
          colorize(ev.buf)
        end,
      })
    end,
  },
}
