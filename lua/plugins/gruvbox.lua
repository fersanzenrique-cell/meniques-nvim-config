--
-- gruvbox.lua
-- =============================
-- The color scheme. `priority = 1000` makes lazy.nvim load this BEFORE
-- everything else so the theme is already applied when other UI plugins
-- start up. Gruvbox light-soft a juego con el escritorio y la terminal.
-- =============================

return {
	{
		"ellisonleao/gruvbox.nvim",
		name = "gruvbox",
		priority = 1000,
		config = function()
			-- flavour: "light" | "dark".
			-- contrast = "soft" es lo que deja el fondo principal en
			-- #f2e5bc en modo light (light0_soft) y #32302f en dark
			-- (dark0_soft). Con el contraste por defecto el fondo light
			-- sería #fbf1c7 y no coincidiría con el de Alacritty
			-- (#f2e5bc), que es el mismo tono del escritorio.
			-- Ojo: palette_overrides no sirve aquí; el plugin lee las
			-- claves light0/light1/dark0..., no bg0/bg1.
			local function set_flavour(flavour)
				vim.o.background = flavour
				require("gruvbox").setup({
					contrast = "soft",
					transparent_mode = false,
					italic = { strings = true, comments = true },
				})
				vim.cmd.colorscheme("gruvbox")
			end

			-- Default = LIGHT (protección ocular, como el resto del sistema).
			set_flavour("light")

			-- Light / dark toggle. Con lualine en theme = "auto" la línea
			-- de estado se re-tematiza al instante.
			vim.api.nvim_create_user_command("ThemeLight",
				function() set_flavour("light") end, {})
			vim.api.nvim_create_user_command("ThemeDark",
				function() set_flavour("dark") end, {})
		end,
	},
}
