return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function ()
  local config = require("nvim-treesitter.config")
  config.setup({
    ensure_installed = {"c","lua","python","java","javadoc","asm"},
    highlight = {enable = true},
    indent = {enable = true},
  })
  end
}
