--[[
  File: plugins.lua
  Description: This file needed for loading plugin list into lazy.nvim and loading plugins
  Info: Use <zo> and <zc> to open and close foldings
  See: https://github.com/wbthomason/packer.nvim
]]

require "helpers/globals"

return {
  -- Mason {{{
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require "extensions.mason"
    end
  },
  -- }}}

  -- Neo Tree {{{
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    config = function ()
      require "extensions.neotree"
    end
  },
  -- }}}

  -- Telescope {{{
  {
    'nvim-telescope/telescope.nvim',
    branch = '0.1.x',
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "ahmedkhalf/project.nvim",
    },
    config = function()
      require "extensions.telescope"
    end
  },
  -- }}}

  -- CMP {{{
  {
    'hrsh7th/nvim-cmp',
    event = "InsertEnter",
    dependencies = {
      'L3MON4D3/LuaSnip',
      'saadparwaiz1/cmp_luasnip',
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-emoji',
      'hrsh7th/cmp-nvim-lsp-signature-help',
      'hrsh7th/cmp-nvim-lua',
      'rafamadriz/friendly-snippets',
    },
    config = function()
      require "extensions.cmp"
    end
  },
  -- }}}

  -- LSP Kind {{{
  {
    'onsails/lspkind-nvim',
    lazy = true,
    config = function()
      require "extensions.lspkind"
    end
  },
  -- }}}

  -- Git Signs{{{
  {
    'lewis6991/gitsigns.nvim',
    lazy = false,
    config = function()
      require "extensions.gitsigns"
    end
  },
  -- }}}

  -- Trouble {{{
  {
    "folke/trouble.nvim",
    dependencies = "kyazdani42/nvim-web-devicons",
    config = function()
      require "extensions.trouble"
    end,
  },
  -- }}}

  -- TreeSitter {{{
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require "extensions.treesitter"
    end
  },
  -- }}}

  -- Theme: Gruvbox Material {{{
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    config = function ()
      require "extensions.colorscheme.gruvbox"
    end
  },
  -- }}}

  -- Theme: Tender {{{
  {
    "jacoborus/tender.vim",
    lazy = false,
    config = function ()
      require "extensions.colorscheme.tender"
    end
  },
  -- }}}

  -- LuaLine {{{
  {
    'nvim-lualine/lualine.nvim',
    lazy = false,
    config = function()
      require "extensions.lualine"
    end
  },

  -- Outline (successor to symbols-outline.nvim) {{{
  {
    'hedyhli/outline.nvim',
    cmd = { 'Outline', 'OutlineOpen' },
    config = function()
      require "extensions.symbols"
    end
  },

  {
    'preservim/tagbar',
    lazy = false,
  },

  {
    "EdenEast/nightfox.nvim",
    lazy = false,
    config = function ()
      require "extensions.colorscheme.nightfox"
    end
  },

  {
    "terrortylor/nvim-comment",
    lazy = false,
    config = function ()
      require "extensions.nvim-comment"
    end
  },

  {
    "echasnovski/mini.nvim",
    version = "*",
    event = 'VeryLazy',
    config = function()
      require('mini.align').setup { mappings = { start = '', start_with_preview = 'g=' } }
    end,
  },

  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function ()
      require "extensions.CodeCompanion"
    end
  },

  {
    "opdavies/toggle-checkbox.nvim",
    config = function()
      vim.keymap.set("n", "<leader>x", ":lua require('toggle-checkbox').toggle()<CR>")
    end,
  },

  {
    "duane9/nvim-rg",
    config = function()
    end,
  },

  {
    "chrisbra/unicode.vim",
    lazy = false,
    config = function()
    end,
  },

  {
    "akinsho/toggleterm.nvim",
    config = function ()
      require "extensions.toggleterm"
    end,
  },
}

-- vim:tabstop=2 shiftwidth=2 expandtab syntax=lua foldmethod=marker foldlevelstart=0 foldlevel=0
