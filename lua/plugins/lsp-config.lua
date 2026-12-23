--
-- lsp-config.lua
-- =============================
-- LSP = Language Server Protocol: how nvim talks to a background program
-- (the "language server") that understands a specific language and gives
-- you autocomplete, go-to-definition, errors, rename, etc., in real time.
--
-- This file is organized in 3 parts:
--   1. Mason: installs the language-server binaries for you automatically.
--   2. Config: tells nvim what each server is and how to start it.
--   3. Keymaps: the keyboard shortcuts those features get.
-- =============================

return {
	-- MASON — installs & manages the language-server binaries.
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	-- Bridges Mason (the installer) and nvim's own LSP setup.
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "neovim/nvim-lspconfig" },
		opts = {
			-- Automatically install these server binaries on first run.
			ensure_installed = {
				"lua_ls",            -- Lua (for this very config)
				"clangd",            -- C / C++
				"jdtls",             -- Java
				"kotlin_language_server", -- Kotlin
				"vtsls",             -- TypeScript / JavaScript / Node
				"angularls",         -- Angular
				"jsonls",            -- JSON
				"html",              -- HTML
				"cssls",             -- CSS / SCSS
				"bashls",            -- Bash scripts
			},
			-- OFF on purpose: with automatic_enable mason-lspconfig turns on
			-- EVERY Mason-installed package that has an lspconfig entry,
			-- including formatter packages that also speak LSP (stylua
			-- started `stylua --lsp` on every Lua buffer). The explicit
			-- vim.lsp.enable() list below enables exactly the servers we want.
			automatic_enable = false,
		},
	},
	-- NVIM-LSPCONFIG — the glue that configures LSP servers in nvim.
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lsp = vim.lsp

			-- Give every server the completion capabilities that nvim-cmp
			-- expects, so LSP autocomplete shows up in the completion popup.
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Apply those capabilities to ALL servers at once.
			-- ("*" = settings that every server inherits)
			lsp.config("*", {
				capabilities = capabilities,
			})

			-- JAVA (jdtls) needs extra flags:
			-- We launch it through Mason's own launcher script, which takes
			-- care of all the -jar / -configuration / -add-opens flags.
			-- --java-executable pins the SYSTEM JDK 25: the launcher defaults
			-- to $JAVA_HOME (Java 21 here), and the current Eclipse bundles
			-- refuse to start on anything older than Java 25 (exit code 13).
			lsp.config("jdtls", {
				cmd = {
					"python3",
					vim.fn.stdpath("data")
						.. "/mason/packages/jdtls/bin/jdtls",
					"--java-executable=/usr/bin/java",
				},
			})

			-- LUA (lua_ls): "vim" is a real global inside Neovim; without
			-- this the server reports false "Undefined global `vim`" errors
			-- when editing init.lua / plugin files.
			lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false },
					},
				},
			})

			-- KOTLIN: give it a stable cache/storage folder even when the
			-- current folder isn't a Gradle/Maven project root (otherwise
			-- the server crashes at init trying to parse a nil path).
			lsp.config("kotlin_language_server", {
				init_options = {
					storagePath = vim.fn.stdpath("data")
						.. "/kotlin-language-server/storage",
				},
			})

			-- Enable the servers by name. For most, defaults are enough.
			-- This is the only place servers get enabled (automatic_enable
			-- is off in mason-lspconfig above).
			for _, server in ipairs({
				"clangd", "jdtls", "kotlin_language_server",
				"vtsls", "angularls", "jsonls", "html", "cssls", "bashls", "lua_ls",
			}) do
				-- SKIP servers whose config is unknown: pcall avoids aborting
				-- startup if a server name does not exist in nvim-lspconfig.
				local ok = pcall(lsp.enable, server)
				if not ok then vim.notify("LSP not ready: " .. server, vim.log.levels.INFO) end
			end

			-- KEYMAPS: shortcuts that work in any buffer once an LSP is active.
			-- "<leader>" = Space (set in vim-options.lua).
			local map = vim.keymap.set
			local on_attach = function(_, bufnr)
				local opts = { buffer = bufnr, noremap = true, silent = true }
				map("n", "K",            lsp.buf.hover,          opts) -- docs for word under cursor
				map("n", "<leader>gd",   lsp.buf.definition,     opts) -- go to definition
				map("n", "<leader>gr",   lsp.buf.references,     opts) -- find all references
				map("n", "<leader>ca",   lsp.buf.code_action,    opts) -- quick fixes / refactors
				map("n", "<leader>rn",   lsp.buf.rename,         opts) -- rename symbol
				map("n", "<leader>gi",   lsp.buf.implementation, opts) -- go to implementation
				map("n", "[d",           vim.diagnostic.goto_prev,{ buffer = bufnr }) -- previous error
				map("n", "]d",           vim.diagnostic.goto_next,{ buffer = bufnr }) -- next error
			end
			lsp.config("*", { on_attach = on_attach })
		end,
	},
}
