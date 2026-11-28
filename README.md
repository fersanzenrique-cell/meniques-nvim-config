# nvim config — walkthrough

This folder IS your Neovim configuration. Neovim runs `init.lua` when it
starts; everything else is just files it pulls in to stay organized.

## The whole picture (one paragraph)

A config is just a program that sets Neovim's options and loads plugins.
Your plugins are managed by **lazy.nvim**, which downloads them, keeps
them updated, and only turns each one on when you actually need it (that's
the "lazy" part — fast startup). Each plugin is described by a small Lua
file that says *which* plugin, *when* to load it, and *what* to configure.

## What each file does

```
~/.config/nvim/
├── init.lua              ENTRY POINT. Sets base options, installs lazy.nvim,
│                         then loads everything below.
├── lazy-lock.json        (auto) The exact version of each plugin. Commit this.
│                         Lets you restore a known-good state with :Lazy restore.
└── lua/
    ├── vim-options.lua   Base editor feel: tabs, line numbers, <Space> leader.
    ├── plugins.lua       A few small plugins shared with everything.
    └── plugins/          One file per plugin/concern:
        ├── catppuccin.lua    The color scheme (mocha).
        ├── lualine.lua       Bottom status line (filename, git branch, ...).
        ├── neotree.lua       File-tree sidebar, toggle with <C-n>.
        ├── telescope.lua     Fuzzy finder (files, text, buffers).
        ├── treesitter.lua    Real syntax highlighting (parses code).
        ├── completions.lua   The autocomplete popup (nvim-cmp + LuaSnip).
        ├── lsp-config.lua    LANGUAGE SERVERS — the brain for each language.
        └── nvimtools.lua     Auto-formatting on save (conform.nvim).
```

## Language support — the two pieces

For every language you edit, Neovim uses a separate background program
(the "language server" / LSP) that gives you autocomplete, go-to-definition,
errors, and rename. These are installed and managed by **Mason** — you never
touch them by hand:

- Java            → jdtls        (via Mason; launched by Mason's launcher)
- C / C++         → clangd       (via Mason)
- Kotlin          → kotlin-language-server (via Mason)
- C#              → omnisharp    (via Mason; needs .NET, installed)
- TypeScript/JS/Node → vtsls     (via Mason)
- Angular         → angularls    (via Mason)
- JSON            → jsonls       (via Mason)
- HTML            → html-lsp     (via Mason)
- CSS / SCSS      → css-lsp      (via Mason)
- Bash            → bashls       (via Mason)
- Lua             → lua_ls       (via Mason)

Formatting-on-save is done by **conform.nvim**, which runs the right external
formatter per filetype (prettier, google-java-format, clang-format, ktlint,
csharpier, stylua, shfmt). Most are installed via Mason.

## Useful commands (Type `:` then the command)

| Command          | What it does                                   |
|------------------|------------------------------------------------|
| `:Lazy`          | Plugin manager UI (update/install/repair)      |
| `:Mason`         | Language server / formatter installer UI       |
| `:TSInstall <lang>` | Install/update a Treesitter parser         |
| `:Format`        | Format the current file manually               |
| `:LspInfo`       | Show which language server is active on a file |

## Keymaps (shortcuts)

`<leader>` means the SPACE key (set in vim-options.lua).

| Keys            | Action                                   |
|-----------------|------------------------------------------|
| `<Space>`       | Leader prefix for custom shortcuts       |
| `<C-n>`         | Toggle the file tree                     |
| `<C-p>`         | Fuzzy-find files (Telescope)             |
| `<Space>ff`     | Find files in the git repo               |
| `<Space>fg`     | Search text across the project           |
| `<Space>fb`     | List open buffers                        |
| `<Space>fm`     | Format the file                          |
| `gd`            | Go to definition                         |
| `gr`            | Find references                          |
| `<Space>ca`     | Code actions / quick fixes               |
| `<Space>rn`     | Rename symbol                            |
| `K`             | Show documentation under the cursor      |
| `[d` / `]d`     | Go to previous / next error (diagnostic) |

## Adding a new language

1. Open `lua/plugins/lsp-config.lua` and add the server's lspconfig name to
   the `ensure_installed` list (see `:help lspconfig` for the name).
2. Add its Treesitter parser name in `lua/plugins/treesitter.lua` if you
   want highlighting.
3. Add a formatter line in `lua/plugins/nvimtools.lua` if it has one.
4. Run `:Mason` (find the server) and `:TSInstall <parser>`.

Then just open a file of that type.

## Troubleshooting

- **Plugins broken / outdated:** `:Lazy restore` (to the locked version) or
  `:Lazy update` (to latest), then restart.
- **A language has no completion:** open a file of that type and run
  `:Mason` — look for the server in the list with an error icon and install
  it. Check `:LspInfo`.
- **First run downloaded too many things slowly:** that's normal — Mason and
  Treesitter install parsers/servers on demand as you open files.

Backup of the previous (broken) config is at
`~/.config/nvim.backup-20261128-194220/`.
