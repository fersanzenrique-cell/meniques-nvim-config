--
-- lualine.lua
-- =============================
-- The status line at the bottom of the screen (filename, git branch,
-- filetype, cursor position, ...). We let lualine pick the active theme
-- ("auto") so it matches the color scheme (gruvbox) even after switching
-- between light and dark with :ThemeLight / :ThemeDark.
-- =============================

return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				options = {
					-- "auto" = auto-match the active colorscheme (catppuccin).
					-- Keeps the status line in sync with the theme without
					-- depending on load order between lualine and the theme.
					theme = "auto",
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
				},
			})
		end,
	},
}
