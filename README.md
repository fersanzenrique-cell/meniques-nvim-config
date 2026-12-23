# meniques-nvim-config

Configuración de Neovim con **lazy.nvim** (gestor de plugins), **Mason** (servidores de lenguaje) y **Treesitter** (resaltado de sintaxis).

Esta carpeta **es** tu configuración de Neovim: Neovim ejecuta `init.lua` al arrancar y carga el resto de ficheros desde ahí.

## Estructura

```
~/.config/nvim/
├── init.lua              PUNTO DE ENTRADA. Opciones base, instala lazy.nvim y carga el resto.
├── lazy-lock.json        Versión exacta de cada plugin. Restaurable con :Lazy restore.
└── lua/
    ├── vim-options.lua   Opciones básicas: tabulaciones, números de línea, <Space> como leader.
    ├── plugins.lua       Plugins pequeños compartidos.
    └── plugins/          Un fichero por plugin o responsabilidad:
        ├── gruvbox.lua       Esquema de colores (gruvbox light-soft; :ThemeLight / :ThemeDark).
        ├── lualine.lua       Barra de estado (nombre, rama git…).
        ├── neotree.lua       Árbol de ficheros, con <C-n>.
        ├── telescope.lua     Buscador difuso (ficheros, texto, buffers).
        ├── treesitter.lua    Resaltado de sintaxis real (analiza el código).
        ├── completions.lua   Autocompletado (nvim-cmp + LuaSnip).
        ├── lsp-config.lua    SERVIDORES DE LENGUAJE: el cerebro de cada lenguaje.
        └── nvimtools.lua     Formateo al guardar (conform.nvim).
```

## Lenguajes

Cada lenguaje usa un programa en segundo plano (LSP) que da autocompletado, ir a definición, errores y renombrado. **Mason** los instala y gestiona:

| Lenguaje                       | Servidor                            |
| ------------------------------ | ----------------------------------- |
| Java                           | jdtls                               |
| C / C++                        | clangd                              |
| Kotlin                         | kotlin-language-server              |
| TypeScript / JavaScript / Node | vtsls                               |
| Angular                        | angularls                           |
| JSON                           | jsonls                              |
| HTML                           | html-lsp                            |
| CSS / SCSS                     | css-lsp                             |
| Bash                           | bashls                              |
| Lua                            | lua_ls                              |

El formateo al guardar lo hace **conform.nvim**, que ejecuta el formateador adecuado por tipo de fichero (prettier, google-java-format, clang-format, ktlint, stylua, shfmt). La mayoría se instalan con Mason.

## Comandos útiles

Escribe `:` y el comando:

| Comando                 | Qué hace                                          |
| ----------------------- | ------------------------------------------------- |
| `:Lazy`                 | Gestor de plugins (instalar, actualizar, reparar) |
| `:Mason`                | Instalador de servidores y formateadores          |
| `:TSInstall <lenguaje>` | Instala o actualiza un parser de Treesitter       |
| `:Format`               | Formatea el fichero actual                        |
| `:LspInfo`              | Muestra qué servidor está activo en el fichero    |

## Atajos

`<leader>` es la tecla **Espacio** (definida en `vim-options.lua`).

| Teclas      | Acción                                        |
| ----------- | --------------------------------------------- |
| `<C-n>`     | Mostrar u ocultar el árbol de ficheros        |
| `<C-p>`     | Buscar ficheros (Telescope)                   |
| `<Space>ff` | Buscar ficheros dentro del repo git           |
| `<Space>fg` | Buscar texto en el proyecto                   |
| `<Space>fb` | Listar buffers abiertos                       |
| `<Space>gd` | Ir a la definición                            |
| `<Space>gr` | Buscar referencias                            |
| `<Space>gi` | Ir a la implementación                        |
| `<Space>ca` | Acciones de código y correcciones rápidas     |
| `<Space>rn` | Renombrar símbolo                             |
| `K`         | Ver documentación del elemento bajo el cursor |
| `[d` / `]d` | Error anterior / siguiente                    |

## Añadir un lenguaje nuevo

1. Añade el nombre del servidor de lspconfig a la lista `ensure_installed` de `lua/plugins/lsp-config.lua` (`:help lspconfig` te dice el nombre).
2. Si quieres resaltado, añade el parser de Treesitter en `lua/plugins/treesitter.lua`.
3. Si tiene formateador, añade una línea en `lua/plugins/nvimtools.lua`.
4. Ejecuta `:Mason` (busca el servidor) y `:TSInstall <parser>`.

## Solución de problemas

- **Plugins rotos o desactualizados:** `:Lazy restore` (vuelve a la versión bloqueada) o `:Lazy update` (la última), y reinicia.
- **Un lenguaje no autocompleta:** abre un fichero de ese tipo, ejecuta `:Mason` y busca el servidor con icono de error. Revisa con `:LspInfo`.
- **La primera ejecución tarda mucho:** es normal. Mason y Treesitter descargan servidores y parsers al abrir ficheros.
- **Cambiar entre tema claro y oscuro:** `:ThemeLight` y `:ThemeDark`.
