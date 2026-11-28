--
-- catppuccin.lua
-- =============================
-- The color scheme. `priority = 1000` makes lazy.nvim load this BEFORE
-- everything else so the theme is already applied when other UI plugins
-- start up. We pick a variant and enable some optional extras.
-- =============================

return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			-- For a LIGHT theme later, add a keymap that re-loads with the
			-- "latte" flavour (dark = "mocha", the default below). See the
			-- :ThemeLight / :ThemeDark commands defined at the bottom.
			local function set_flavour(flavour)
				require("catppuccin").setup({
					flavour = flavour, -- dark: mocha | light: latte
					transparent_background = false,
					integrations = {
						treesitter = true,
						native_lsp = {
							enabled = true,
							virtual_text = { errors = { "italic" }, hint = { "italic" } },
						},
						lualine = true,
						telescope = { enabled = true },
						neo_tree = true,
					},
				})
				vim.cmd.colorscheme("catppuccin")
			end

			-- Default = LIGHT.
			set_flavour("latte")

			-- Light / dark toggle. With lualine set to theme = "auto" these
			-- instantly re-theme the status line too.
			vim.api.nvim_create_user_command("ThemeLight",
				function() set_flavour("latte") end, {})
			vim.api.nvim_create_user_command("ThemeDark",
				function() set_flavour("mocha") end, {})
			-- If you want a single key toggle instead of two commands, map one
			-- of these; e.g. <leader>bw = set the "b"ackground mode.
		end,
	},
}
