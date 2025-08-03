local plugins = {
  {"tpope/vim-surround" },
  { 'christoomey/vim-tmux-navigator',
  lazy = false},
{
  "neovim/nvim-lspconfig",
   config = function()
      require "plugins.configs.lspconfig"
      require "custom.configs.lspconfig"
      require "custom.configs.lspFormating"
   end,
},
  -- {
  -- "neovim/nvim-lspconfig",
  --
  --  dependencies = {
  --    "jose-elias-alvarez/null-ls.nvim",
  --    config = function()
  --      require "custom.configs.null-ls"
  --    end,
  --  },
  --  config = function()
  --     require "plugins.configs.lspconfig"
  --     require "custom.configs.lspconfig"
  --  end,
  -- },

-- {
--   "neovim/nvim-lspconfig",
--    config = function()
--       require "custom.configs.lspconfig"
--    end,
-- },
-- {
--     "Exafunction/codeium.nvim",
--     dependencies = {
--         "nvim-lua/plenary.nvim",
--         "hrsh7th/nvim-cmp",
--     },
--     config = function()
--         require("codeium").setup({
--       api_key_cmd = "echo 'sk-0495798cf1784802b7cc267a77b9433a'",
--       api_host = "api.deepseek.com",
--         })
--     end
-- },
{
  'Exafunction/windsurf.vim',
  event = 'BufEnter',
  lazy  = true,
  -- api_key_cmd = "echo 'sk-986f0655a5644519a0cd610e9fbce312',
  -- api_host = "api.deepseek.com",
}
}
return plugins
