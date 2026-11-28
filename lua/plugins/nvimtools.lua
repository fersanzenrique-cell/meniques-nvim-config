--
-- nvimtools.lua
-- =============================
-- FORMATTING with conform.nvim.
-- Instead of the old deprecated tool (null-ls/none-ls), we now use
-- conform.nvim, which just runs the right external FORMATTER for the
-- current filetype and applies the result.
--
-- Formatters needed (installed separately via Mason, npm, or as scripts):
--   prettierd           -> JS/TS, JSON, HTML, CSS, Markdown
--   google-java-format  -> Java
--   clang-format        -> C / C++
--   ktlint              -> Kotlin
--   csharpier           -> C#       (standalone dotnet tool, see setup notes)
--   stylua              -> Lua
--   shfmt               -> shell scripts
-- =============================

return {
	{
		"stevearc/conform.nvim",
		event = { "BufReadPre", "BufNewFile" },
		-- NOTE: we call setup() explicitly inside config() on purpose so the
		-- options below are applied no matter how lazy.nvim loads the plugin.
		config = function()
			local conform = require("conform")

			conform.setup({
				formatters = {
					-- csharpier 0.30 changed its CLI: there is no "format"
					-- subcommand, and when given no path it reads the buffer
					-- from stdin and only writes the result to stdout with
					-- --write-stdout. conform's built-in definition still
					-- targets the old CLI, so we override it here.
					csharpier = {
						command = "csharpier",
						args = { "--no-cache", "--write-stdout" },
						stdin = true,
					},
				},
				formatters_by_ft = {
					-- Language -> the formatter(s) to run. Order matters.
					lua        = { "stylua" },
					javascript = { "prettierd", "prettier", stop_after_first = true },
					typescript = { "prettierd", "prettier", stop_after_first = true },
					jsx        = { "prettierd", "prettier", stop_after_first = true },
					tsx        = { "prettierd", "prettier", stop_after_first = true },
					json       = { "prettierd", "prettier", stop_after_first = true },
					html       = { "prettierd", "prettier", stop_after_first = true },
					css        = { "prettierd", "prettier", stop_after_first = true },
					markdown   = { "prettierd", "prettier", stop_after_first = true },
					java       = { "google-java-format" },
					c          = { "clang-format" },
					cpp        = { "clang-format" },
					kotlin     = { "ktlint" },
					cs         = { "csharpier" },
					bash       = { "shfmt" },
					sh         = { "shfmt" },
				},
				format_on_save = {
					-- Format the file automatically each time you save.
					timeout_ms = 2000,
					lsp_fallback = true, -- if no formatter matches, ask the LSP
				},
			})

			-- CLI command to format the whole buffer manually: :Format
			vim.api.nvim_create_user_command("Format", function()
				conform.format({ bufnr = 0 }, nil)
			end, { desc = "Format buffer with conform" })
		end,
	},
}
