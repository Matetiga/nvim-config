return  {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", 
    "MunifTanjim/nui.nvim",
    -- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
  },
  lazy = false, -- neo-tree will lazily load itself
  ---@module "neo-tree"
  ---@type neotree.Config?
  opts = {
    -- fill any relevant options here
  },

  -- Important:
  --   to open split panel on the same Window with Neo-Tree (instead of opening it with 'enter')
  --   s : to open it in vertical split 
  --   i : to open it in horizontal split 
  --   t : to open it in a new Tab
      
  config = function()
    -- this will swap to the tree panel 
    vim.keymap.set('n', '<C-n>', ':Neotree focus <CR>', {})
    -- this will toggle the tree panel
    vim.keymap.set('n', '<C-m>', ':Neotree filesystem toggle left<CR>', {})
  end
}

