return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          keys = {
            { "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
          },
          capabilities = {
            offsetEncoding = { "utf-16" },
          },
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            "--query-driver=**/*gcc*,**/*g++*,**/*xtensa-esp32*-elf-gcc*",
            "--clang-tidy",
          },
          init_options = {
            usePlaceholders = true,
            completeUnimported = true,
            clangdFileStatus = true,
          },
          -- Отключаем конкретные диагностические сообщения через Neovim, если они всё же пролезут
          handlers = {
            ["textDocument/publishDiagnostics"] = vim.lsp.with(vim.lsp.diagnostic.on_publish_diagnostics, {
              -- Можно фильтровать ошибки здесь, но лучше сначала через флаги выше
              undercurl = true,
            }),
          },
          on_attach = function(client, bufnr)
            if client.server_capabilities.inlayHintProvider then
              vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end
          end,
        },
        ruff = {
          -- Принудительно передаем настройки в LSP
          init_options = {
            settings = {
              lineLength = 80,
              lint = {
                enable = true,
                select = { "E", "F", "I" },
                ignore = { "E501" }, -- Заигнорь тут E501, чтобы не бесило, если форматтер чуть опоздал
              },
              format = {
                args = { "--line-length=80" },
              },
            },
          },
        },
        rust_analyzer = {

          settings = {

            ["rust-analyzer"] = {
              cargo = {
                buildScripts = {
                  enable = true,
                },
              },
              procMacro = {
                enable = true,
              },
              checkOnSave = {
                command = "clippy",
              },
              diagnostics = {
                disabled = { "unresolved-proc-macro" },
              },
            },
          },
        },
      },
    },
  },
}
