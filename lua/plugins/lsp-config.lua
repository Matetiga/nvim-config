return{
  {
    "williamboman/mason.nvim",

    config = function ()
      require("mason").setup()
    end
  },
  {
    "mason-org/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        -- in here should be all languages to be installed
        ensure_installed = {"lua_ls", "ts_ls", "html", "cssls", "jdtls", "clangd"},
      })
    end
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "hrsh7th/cmp-nvim-lsp"
    },
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      
      -- Configure LSP servers with capabilities
      vim.lsp.config('lua_ls', {
        capabilities = capabilities,
      })
      vim.lsp.config('ts_ls', {
        capabilities = capabilities,
      })
      vim.lsp.config('html', {
        capabilities = capabilities,
      })
      vim.lsp.config('cssls', {
        capabilities = capabilities,
      })
      vim.lsp.config('jdtls', {
        capabilities = capabilities,
      })
      vim.lsp.config('clangd', {
        capabilities = capabilities,
      })
      
      -- Enable the language servers
      vim.lsp.enable('lua_ls')
      vim.lsp.enable('ts_ls')
      vim.lsp.enable('html')
      vim.lsp.enable('cssls')
      vim.lsp.enable('jdtls')
      vim.lsp.enable('clangd')
      
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
      vim.keymap.set({'n', 'v'}, '<space>ca', vim.lsp.buf.code_action, {})
    end
  }
}
