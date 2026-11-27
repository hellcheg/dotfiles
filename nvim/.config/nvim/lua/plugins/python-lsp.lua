return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- 1. TY: ТОЛЬКО автодополнение (для автоимпортов) и быстрые действия (Code Actions)
        ty = {
          enabled = true,
          mason = false,
          on_attach = function(client, bufnr)
            -- Отключаем лишние функции
            client.server_capabilities.hoverProvider = false
            client.server_capabilities.definitionProvider = false
            client.server_capabilities.typeDefinitionProvider = false
            client.server_capabilities.implementationProvider = false
            client.server_capabilities.referencesProvider = false
            client.server_capabilities.renameProvider = false
            client.server_capabilities.signatureHelpProvider = false
            client.server_capabilities.documentSymbolProvider = false
            client.server_capabilities.workspaceSymbolProvider = false
            client.server_capabilities.inlayHintProvider = false
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
            client.server_capabilities.diagnosticProvider = nil

            -- Жестко отключаем отображение диагностики для этого клиента в Neovim
            local ns = vim.lsp.diagnostic.get_namespace(client.id)
            vim.diagnostic.enable(false, { ns_id = ns })
          end,
          handlers = {
            ["textDocument/publishDiagnostics"] = function() end,
            ["textDocument/diagnostic"] = function()
              return { kind = "full", items = {} }
            end,
          },
        },
        -- ty = {
        --   enabled = true,
        --   on_attach = function(client)
        --     -- Отключаем навигацию, подсказки и рефакторинг (это делает basedpyright)
        --     client.server_capabilities.hoverProvider = false
        --     client.server_capabilities.definitionProvider = false
        --     client.server_capabilities.typeDefinitionProvider = false
        --     client.server_capabilities.implementationProvider = false
        --     client.server_capabilities.referencesProvider = false
        --     client.server_capabilities.renameProvider = false
        --     client.server_capabilities.signatureHelpProvider = false
        --     client.server_capabilities.documentSymbolProvider = false
        --     client.server_capabilities.workspaceSymbolProvider = false
        --     client.server_capabilities.inlayHintProvider = false
        --     client.server_capabilities.documentFormattingProvider = false
        --     client.server_capabilities.documentRangeFormattingProvider = false
        --   end,
        --   -- Отключаем все предупреждения и ошибки от ty в редакторе
        --   handlers = {
        --     ["textDocument/publishDiagnostics"] = function() end,
        --   },
        -- },

        -- 2. BASEDPYRIGHT: проверка типов, навигация (gd, gr), документация (K), переименование
        basedpyright = {
          enabled = true,
          settings = {
            basedpyright = {
              disableOrganizeImports = true,
            },
            python = {
              analysis = {
                typeCheckingMode = "standard",
                autoImportCompletions = false,
                diagnosticSeverityOverrides = {
                  reportUnreachable = "warning", -- или "hint" для тусклого текста
                },
              },
            },
          },
          on_attach = function(client)
            client.server_capabilities.completionProvider = nil
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end,
        },
        -- 3. RUFF: линтинг стиля, сортировка импортов и форматирование кода
        ruff = {
          enabled = true,
          on_attach = function(client)
            -- Отключаем документацию при наведении (её даёт basedpyright)
            client.server_capabilities.hoverProvider = false
          end,
        },
      },
    },
  },

  -- Скрываем всплывающую галочку прогресса basedpyright в углу экрана
  {
    "folke/noice.nvim",
    opts = {
      routes = {
        {
          filter = {
            event = "lsp",
            kind = "progress",
            find = "basedpyright",
          },
          opts = { skip = true },
        },
      },
    },
  },
}
