--[[
  File: symbols.lua
  Description: treelike view for symbols
  See: https://github.com/hedyhli/outline.nvim
]]

local opts = {
  symbols = {
    icons = {
      File = { icon = "", hl = "@markup.link.url" },
      Module = { icon = "󰕳", hl = "@module" },
      Namespace = { icon = "󰌗", hl = "@module" },
      Package = { icon = "󰏖", hl = "@module" },
      Class = { icon = "󰠲", hl = "@type" },
      Method = { icon = "", hl = "@function.method" },
      Property = { icon = "", hl = "@function.method" },
      Field = { icon = "󰓼", hl = "@variable.member" },
      Constructor = { icon = "", hl = "@constructor" },
      Enum = { icon = "", hl = "@type" },
      Interface = { icon = "", hl = "@type" },
      Function = { icon = "󰊕", hl = "@function" },
      Variable = { icon = "󰫧", hl = "@constant" },
      Constant = { icon = "", hl = "@constant" },
      String = { icon = "󰅳", hl = "@string" },
      Number = { icon = "#", hl = "@number" },
      Boolean = { icon = "", hl = "@boolean" },
      Array = { icon = "󰅪", hl = "@constant" },
      Object = { icon = "⦿", hl = "@type" },
      Key = { icon = "󰌋", hl = "@type" },
      Null = { icon = "NULL", hl = "@type" },
      EnumMember = { icon = "", hl = "@variable.member" },
      Struct = { icon = "󰙅", hl = "@type" },
      Event = { icon = "", hl = "@type" },
      Operator = { icon = "󰆕", hl = "@operator" },
      TypeParameter = { icon = "󰊄", hl = "@variable.parameter" },
      Component = { icon = "󰻋", hl = "@function" },
      Fragment = { icon = "", hl = "@constant" },
    },
  },
}

require("outline").setup(opts)
