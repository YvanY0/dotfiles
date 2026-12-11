return {
  "neovim/nvim-lspconfig",
  dependencies = {
    {
      "mason-org/mason-lspconfig.nvim",
      dependencies = { "mason-org/mason.nvim" },
    },
  },
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = { "pyright", "rust_analyzer", "lua_ls", "jsonls", "yamlls", "gopls" },
      automatic_enable = false,
    })

    require "configs.lspconfig"
  end,
}
