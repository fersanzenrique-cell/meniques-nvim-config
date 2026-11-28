--
-- telescope.lua
-- =============================
-- Fuzzy finder (like Cmd+P / Ctrl+P in VS Code): search files, text across
-- the project, etc. `ui-select` replaces nvim's boring dropdown menus
-- with a Telescope window (e.g. for LSP code actions).
-- =============================

return {
	-- The fuzzy finder itself.
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<C-p>",     "<cmd>Telescope find_files<CR>",    desc = "Find files" },
			{ "<leader>ff", "<cmd>Telescope git_files<CR>",    desc = "Find git files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<CR>",    desc = "Search text in project" },
			{ "<leader>fb", "<cmd>Telescope buffers<CR>",      desc = "List open buffers" },
		},
	},
	-- Nicer dropdown selection windows (replaces plain : prompt lists).
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
