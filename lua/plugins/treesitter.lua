
return{
    "nvim-treesitter/nvim-treesitter", 
    build = ":TSUpdate",

  config = function()
    local config = require("nvim-treesitter.configs")
    config.setup({
      -- install new parsers for treesitter
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end
}
