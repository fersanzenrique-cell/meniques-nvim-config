--
-- treesitter.lua
-- =============================
-- Treesitter is nvim's real syntax highlighter: it PARSES the code into a
-- syntax tree instead of using regex, giving accurate color + indentation.
--
-- In Neovim 0.12, the highlighting itself is built into core (turned on
-- automatically the moment a parser exists for the file's language). That
-- means nvim-treesitter is now just the *installer* of parser libraries.
-- Its modern API takes only `install_dir` in setup(); legacy keys such as
-- `ensure_installed` / `auto_install` / `highlight` / `indent` are ignored
-- by current builds (they silently did nothing — nothing got installed).
--
-- So we: (1) set up the installer with defaults, (2) install the parsers
-- we want explicitly, synchronously, so highlighting actually works.
-- =============================

return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false, -- load at startup so parsers are ready on first file
		config = function()
			require("nvim-treesitter").setup() -- defaults: install to stdpath("data")/site/

			-- Install the parsers we need for every language used.
			-- Runs synchronously (wait up to 3 min) so the first real session
			-- has highlighting immediately; afterwards they're cached.
			local ok, nvimts = pcall(require, "nvim-treesitter")
			if ok then
				nvimts.install({
					"lua", "c", "cpp", "java", "kotlin", "c_sharp",
					"javascript", "typescript", "tsx", "html", "css", "json",
					"bash", "python", "markdown", "vim", "vimdoc",
				}):wait(180000) -- `:wait` blocks; max 3 minutes
			end
		end,
	},
}
