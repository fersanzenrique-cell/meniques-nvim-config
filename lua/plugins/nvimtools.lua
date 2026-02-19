return {
  "nvimtools/none-ls.nvim",
  config = function()
    local null_ls = require("null-ls")

    null_ls.setup({
      sources = {

        ----------------------------------------------------------------
        -- C / C++
        ----------------------------------------------------------------
        null_ls.builtins.formatting.clang_format,
        null_ls.builtins.diagnostics.cppcheck,

        ----------------------------------------------------------------
        -- Lua
        ----------------------------------------------------------------
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.diagnostics.selene,

        ----------------------------------------------------------------
        -- Ruby
        ----------------------------------------------------------------
        null_ls.builtins.formatting.rubocop,
        null_ls.builtins.diagnostics.rubocop,

        ----------------------------------------------------------------
        -- JavaScript / TypeScript
        ----------------------------------------------------------------
        null_ls.builtins.formatting.prettier,
        null_ls.builtins.diagnostics.eslint_d,

        ----------------------------------------------------------------
        -- Java
        ----------------------------------------------------------------
        null_ls.builtins.formatting.google_java_format,
        null_ls.builtins.diagnostics.checkstyle,
      },
    })
    vim.api.nvim_create_autocmd("BufWritePre", {
      callback = function()
        vim.lsp.buf.format({ async = false })
      end,
    })
  end,
}

