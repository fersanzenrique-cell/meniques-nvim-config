--
-- completions.lua
-- =============================
-- nvim-cmp = the autocomplete popup. Multiple "sources" feed it items:
--   LSP      : symbols the language server knows about (the main one)
--   LuaSnip  : code snippets (see friendly-snippets -> LuaSnip below)
--   buffer   : words already in the current file
--   path     : file paths as you type
-- =============================

return {
	-- The completion engine itself.
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",  -- LSP source
			"hrsh7th/cmp-buffer",    -- buffer source
			"hrsh7th/cmp-path",      -- path source
			"saadparwaiz1/cmp_luasnip", -- snippet source (maintained fork)
		},
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			-- Load snippets from the "friendly-snippets" collection lazily.
			require("luasnip.loaders.from_vscode").lazy_load()

			cmp.setup({
				snippet = {
					-- How a snippet gets created when you pick it.
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(), -- doc side panel
				},
				mapping = cmp.mapping.preset.insert({
					["<C-Space>"] = cmp.mapping.complete(),           -- force-open popup
					["<C-e>"]     = cmp.mapping.abort(),              -- close popup
					["<CR>"]      = cmp.mapping.confirm({ select = true }), -- accept
					["<Tab>"]     = cmp.mapping.select_next_item(),   -- next candidate
					["<S-Tab>"]   = cmp.mapping.select_prev_item(),   -- previous candidate
					["<C-d>"]     = cmp.mapping.scroll_docs(4),       -- scroll doc
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" }, -- LSP suggestions (the important one)
					{ name = "luasnip" },  -- snippets
					{ name = "path" },     -- file paths
				}, {
					{ name = "buffer" },   -- words in the current file
				}),
			})
		end,
	},
	-- LUASNIP = the snippet engine. friendly-snippets provides thousands
	-- of ready-made snippets for every language.
	{
		"L3MON4D3/LuaSnip",
		dependencies = { "rafamadriz/friendly-snippets" },
	},
}
