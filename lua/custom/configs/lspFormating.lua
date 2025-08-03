
local on_attach = function(client, bufnr)
  -- Format on save
  if client.supports_method("textDocument/formatting") then
    -- vim.api.nvim_clear_autocmds({ group = "LspFormatting", buffer = bufnr })
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("LspFormatting", { clear = true }),
      buffer = bufnr,
      callback = function()

        vim.lsp.buf.format { async = false }
        -- vim.lsp.buf.format({ bufnr = bufnr })
      end,
    })
  end
end

-- Example LSP config using `on_attach`
require("lspconfig").gopls.setup({
  on_attach = on_attach,
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})


require("lspconfig").ts_ls.setup({
  on_attach = on_attach,
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})


require("lspconfig").html.setup({
  on_attach = on_attach,
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
