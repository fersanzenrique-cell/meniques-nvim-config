--
-- plugins.lua
-- =============================
-- Small shared list of plugins that don't have their own file.
-- Each entry is { repo } with optional settings. lazy.nvim gathers these
-- together with everything in lua/plugins/*.lua.
-- Run :Lazy to see the plugin manager UI.
-- =============================

return {
	-- Required helper libraries (other plugins depend on these).
	{ "nvim-lua/plenary.nvim" },   -- a bunch of useful Lua functions
	{ "nvim-tree/nvim-web-devicons" }, -- file-type icons (for the file tree, status line...)

	-- Git integration inside nvim (:G / :Git in a file shows git status).
	{ "tpope/vim-fugitive" },

	-- Auto-close brackets/quotes as you type.
	{ "windwp/nvim-autopairs", config = function() require("nvim-autopairs").setup() end },

	-- Toggle comments with gcc (line) / gbc (visual block).
	{ "numToStr/Comment.nvim", config = function() require("Comment").setup() end },
}
