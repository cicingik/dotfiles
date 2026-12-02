return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      json = { "jq" }, -- Or "prettier", "fixjson"
      lua = { "stylua" },
      python = { "isort", "black" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      vue = { "prettier" },
      svelte = { "prettier" },
      css = { "prettier" },
      scss = { "prettier" },
      html = { "prettier" },
    },
    formatters = {
      -- only in projects with a prettier config; otherwise the LSP formats
      prettier = { require_cwd = true },
    },
    format_on_save = function(bufnr)
      -- go.nvim formats Go on save (goimports via gopls)
      if vim.bo[bufnr].filetype == "go" then
        return
      end
      return { timeout_ms = 500, lsp_format = "fallback" }
    end,
  },
}
