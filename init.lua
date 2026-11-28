--
-- init.lua
-- =============================
-- Entry point of the whole config. nvim runs this file on startup.
-- It does three things, in order:
--   1. Apply the basic editor options (from vim-options.lua).
--   2. Install lazy.nvim (the plugin manager) if it isn't already.
--   3. Load every plugin spec in lua/plugins.lua and lua/plugins/*.lua.
-- =============================

-- 1) Basic editor options.
require("vim-options")

-- 2) Bootstrap lazy.nvim.
--    lazy.nvim is the plugin MANAGER: it downloads plugins, keeps them
--    updated, and only loads each ONE when you actually need it.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local repo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({
		"git", "clone", "--filter=blob:none", "--branch=stable", repo, lazypath,
	})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
		}, true, {})
		return
	end
end
vim.opt.rtp:prepend(lazypath)

-- 3) Load the plugins.
--    "import = 'plugins'" tells lazy.nvim to read BOTH:
--       lua/plugins.lua          (small shared list)
--       lua/plugins/*.lua        (one file per plugin/group)
--    Each of those files returns a Lua table describing one or more
--    plugins. lazy.nvim collects them all and installs/loads them.
require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	install = { colorscheme = { "catppuccin" } },
	checker = { enabled = false }, -- update manually via :Lazy update
	change_detection = { notify = false },
})
