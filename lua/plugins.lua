-- lazy.nvim setup
require("lazy").setup({

  -- Colorscheme
  {
      "catppuccin/nvim",
      name = "catppuccin",
      priority = 1000,
      config = function()
          vim.cmd.colorscheme("catppuccin")
      end,
  },

  -- Statusline
  {
      "nvim-lualine/lualine.nvim",
      config = function()
          require("config.lualine")
      end,
  },

  -- Syntax highlighting
  {
      "nvim-treesitter/nvim-treesitter",
      branch = "main",
      lazy = false,
      build = ":TSUpdate",
      config = function()
        require("config.treesitter")
      end,
  },

  { "nvim-tree/nvim-web-devicons", opts = {} },

  -- File explorer
  {
      "nvim-tree/nvim-tree.lua",
      config = function()
            require("config.nvim-tree")
      end,
  },

  -- Addition module to move in object and function
  {
      "nvim-treesitter/nvim-treesitter-textobjects",
      branch = "main",
      dependencies = { "nvim-treesitter" },
  },

  -- Fuzzy finder
  {
      "nvim-telescope/telescope.nvim",
      dependencies = {
          "nvim-lua/plenary.nvim",
          "nvim-tree/nvim-web-devicons",
      },
      config = function ()
            require("config.telescope")
      end,
  },

  -- LSP + Mason setup
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require("config.lsp")
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright",
                    "clangd",
                    "lua_ls",
                    "bashls"}, -- adjust as needed
        automatic_installation = true,
      })
    end,
  },

  -- Linter and formatter
  {
    "nvimtools/none-ls.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvimtools/none-ls-extras.nvim",
    },
    config = function()
      require("config.none-ls")
    end,
  },

  -- Completion engine
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      require("config.cmp")
    end,
  },

  -- Git utility
  {
  "tpope/vim-fugitive",
  cmd = { "Git", "G", "Gstatus", "Gdiffsplit", "Gread", "Gwrite" },
  },

  {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("config.gitsigns")
  end,
  event = { "BufReadPre", "BufNewFile" },
  },

  -- Toggle term
  {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("config.toggleterm")
  end,
  keys = { [[<C-\>]] }, -- loads on terminal toggle
  },
  -- Buffer line
  {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("config.bufferline")
  end,
  event = "VeryLazy",
  },

  -- Comment bloks
  {
  "numToStr/Comment.nvim",
  config = function()
    require("Comment").setup()
  end,
  },

  -- Copilot inline ghost-text suggestions
  {
    "github/copilot.vim",
    event = "InsertEnter",
    cmd = "Copilot",
    config = function()
      require("config.copilot")
    end,
  },

  -- AI sidebar (Claude, Codex, etc.)
  {
    "folke/sidekick.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = function()
      require("config.sidekick")
    end,
    event = "VeryLazy",
  },
})
