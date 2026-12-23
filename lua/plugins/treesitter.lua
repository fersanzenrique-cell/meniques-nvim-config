--
-- treesitter.lua
-- =============================
-- Treesitter is nvim's real syntax highlighter: it PARSES the code into a
-- syntax tree instead of using regex, giving accurate color + indentation.
--
-- In Neovim 0.12+ the highlighting engine lives in core, but it is NOT
-- turned on automatically when a parser exists: something must call
-- vim.treesitter.start() for the buffer (core's own ftplugins only do it
-- for a couple of languages, e.g. lua and markdown). That means
-- nvim-treesitter is now just the *installer* of parser libraries.
-- Its modern API takes only `install_dir` in setup(); legacy keys such as
-- `ensure_installed` / `auto_install` / `highlight` / `indent` are ignored
-- by current builds (they silently did nothing — nothing got installed).
--
-- So we: (1) set up the installer with defaults, (2) install the parsers
-- we want explicitly, synchronously, (3) start Treesitter highlighting on
-- FileType whenever the parser for that language is installed.
-- =============================

local parsers = {
	"lua", "c", "cpp", "java", "kotlin", "c_sharp",
	"javascript", "typescript", "tsx", "html", "css", "json",
	"bash", "python", "markdown", "vim", "vimdoc",
}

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
				nvimts.install(parsers):wait(180000) -- `:wait` blocks; max 3 minutes
			end

			-- Start highlighting for every buffer whose language has a parser
			-- installed. vim.treesitter.start() also turns off the old regex
			-- syntax for that buffer; if the parser is missing the pcall fails
			-- before that and the regex highlighting stays.
			local function start(bufnr)
				local ft = vim.bo[bufnr].filetype
				if ft == "" then
					return
				end
				local lang = vim.treesitter.language.get_lang(ft) or ft
				pcall(vim.treesitter.start, bufnr, lang)
			end

			local group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true })
			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				callback = function(ev)
					start(ev.buf)
				end,
			})
			-- Buffers already open before this autocmd existed (e.g. the file
			-- passed on the command line).
			for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_loaded(bufnr) then
					start(bufnr)
				end
			end
		end,
	},
}
