--
-- neotree.lua
-- =============================
-- The file-tree sidebar (like the Explorer panel in VS Code). Lazy-loaded:
-- only starts when you actually press <C-n>, so it doesn't slow startup.
-- The `dependencies` are libraries it needs; the keymap toggles it.
-- =============================

return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		keys = {
			{ "<C-n>", ":Neotree toggle<CR>", desc = "Toggle file tree" },
		},
	},
}
