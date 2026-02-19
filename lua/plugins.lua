return {
    { 'nvim-lua/plenary.nvim' },
    { 'nvim-lua/popup.nvim' },
    { 'nvim-tree/nvim-web-devicons' },
    { 'williamboman/mason.nvim', config = function() require('mason').setup() end },
    { 'williamboman/mason-lspconfig.nvim', config = function() require('mason-lspconfig').setup() end },
    { 'neovim/nvim-lspconfig' },
    { 'hrsh7th/nvim-cmp' },
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/cmp-buffer' },
    { 'hrsh7th/cmp-path' },
    { 'saadparwaiz1/cmp_luasnip' },
    { 'L3MON4D3/LuaSnip' },
    { 'mfussenegger/nvim-jdtls' },
    { 'tpope/vim-fugitive' },
    { 'windwp/nvim-autopairs', config = function() require('nvim-autopairs').setup{} end },
    { 'numToStr/Comment.nvim', config = function() require('Comment').setup{} end },
    
    
    lazy = false -- neo-tree will lazily load itself
}
