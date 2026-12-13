return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } },
            },
          },
        },
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--completion-style=detailed",
            "--header-insertion=iwyu",
          },
        },
        pylsp = {
          filetypes = { "python" },
          settings = {
            pylsp = {
              plugins = {
                pylint = { enabled = false },
                pycodestyle = { enabled = false },
                pyflakes = { enabled = true },
                mccabe = { enabled = false },
              },
            },
          },
        },
        marksman = {
          filetypes = { "markdown", "markdown.mdx" },
        },
        ts_ls = {
          filetypes = {
            "javascript",
            "javascriptreact",
            "javascript.jsx",
            "typescript",
            "typescriptreact",
            "typescript.tsx",
          },
          init_options = {
            preferences = {
              includeCompletionsWithSnippetInsertions = true,
            },
          },
        },
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "lua_ls",
        "clangd",
        "pylsp",
        "marksman",
        "ts_ls",
      },
    },
  },
}
