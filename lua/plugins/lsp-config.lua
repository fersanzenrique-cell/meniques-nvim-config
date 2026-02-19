return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
			opts = {}
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "clangd", "eslint", "cssls", "bashls", "jdtls" },
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			local servers = {
				"lua_ls",
				"clangd",
				"eslint",
				"cssls",
				"bashls",
				"ruby_lsp",
				-- "jdtls", -- ⚠️ mejor no activarlo así
			}
			local home = vim.fn.expand("~")
			local jdtls = home .. "/.local/share/jdtls"

			local workspace = home .. "/.cache/jdtls-workspace/" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")

			vim.lsp.config("jdtls", {
				cmd = {
					"java",
					"-Declipse.application=org.eclipse.jdt.ls.core.id1",
					"-Dosgi.bundles.defaultStartLevel=4",
					"-Declipse.product=org.eclipse.jdt.ls.core.product",
					"-Dlog.level=ALL",
					"-Xmx1g",
					"--add-modules=ALL-SYSTEM",
					"--add-opens",
					"java.base/java.util=ALL-UNNAMED",
					"--add-opens",
					"java.base/java.lang=ALL-UNNAMED",

					"-jar",
					vim.fn.glob(jdtls .. "/plugins/org.eclipse.equinox.launcher_*.jar"),

					"-configuration",
					jdtls .. "/config_linux",

					"-data",
					workspace,
				},
			})

			vim.lsp.enable("jdtls")

			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
			end
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
		end,
	},
}
