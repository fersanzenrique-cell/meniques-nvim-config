return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
  require'nvim-treesitter'.setup {
    require'nvim-treesitter'.install { "lua", "java", "javascript", "c" },
    highlight = { enable = true },
    indent = { enable = true }
  }
  end
}
