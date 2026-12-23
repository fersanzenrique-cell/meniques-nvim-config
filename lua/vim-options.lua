--
-- vim-options.lua
-- =============================
-- Base editor options. These are the "feel" of the editor: tabs, line
-- numbers, leader key, etc. Run `:help options` inside nvim to see the
-- full list of what you can set here.
-- =============================

-- --- Whitespace / tabs ------------------------------------------------
-- expandtab: typing TAB inserts spaces (not a real tab char).
-- tabstop   : width shown for a real tab character (rarely used once
--             expandtab is on; set to 4 for consistency).
-- softtabstop: how many columns pressing TAB moves (editing feels like 4).
-- shiftwidth : how many columns '>' / '<' / autoindent use.
vim.opt.expandtab    = true
vim.opt.tabstop      = 4
vim.opt.softtabstop  = 4
vim.opt.shiftwidth   = 4

-- --- Line numbers ------------------------------------------------------
-- number         : show absolute line number on the current line.
-- relativenumber : show distances from cursor on the other lines (great
--                  for motions like 5j = "down 5 lines").
vim.opt.number       = true
vim.opt.relativenumber = true

-- --- Looks -------------------------------------------------------------
-- guifont: fuente para Neovim GUI (Neovide, nvim-qt...). En terminal
-- manda la fuente de la terminal, así que esto solo afecta a la GUI.
vim.o.guifont = "Courier New:h14"
-- cursorline  : highlight the line the cursor is on.
-- termguicolors: full 24-bit color (required for gruvbox).
vim.opt.cursorline   = true
vim.opt.termguicolors = true

-- --- File behavior -----------------------------------------------------
-- undo file lives on disk so undo survives closing/reopening a file.
vim.opt.undofile     = true

-- --- Leader key --------------------------------------------------------
-- Mapleader is the "prefix" for custom shortcuts. Common convention is
-- space. So "<leader>" in mappings below means "Space".
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- --- Scrolling & search ------------------------------------------------
-- new window splits go to the right / below (more like modern editors).
vim.opt.splitright    = true
vim.opt.splitbelow    = true
-- incremental search + highlight while typing; clear with <Esc> later.
vim.opt.incsearch     = true
vim.opt.hlsearch      = true
-- Bash-like tab-completion of commands instead of vim's default.
vim.opt.wildmode      = "longest:full,full"

-- Swap/backup noise: keep it out of the project directory.
vim.opt.swapfile      = false
vim.opt.backup        = false

-- --- Portapapeles ------------------------------------------------------
-- Usa el portapapeles del sistema (+ y *) como registro por defecto.
vim.opt.clipboard = "unnamedplus"

-- Ctrl+Shift+C copia la seleccion (modo visual) al portapapeles del sistema.
-- Neovim activa el protocolo CSI u al arrancar, asi que la terminal le envia
-- Ctrl+Shift+C distinto de Ctrl+C; el mapeo solo existe en modo visual.
vim.keymap.set("v", "<C-S-c>", '"+y', { desc = "Copiar seleccion al portapapeles" })
