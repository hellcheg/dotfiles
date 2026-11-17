return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      gopls = {
        settings = {
          gopls = {
            -- Заставляет gopls принудительно искать и уважать go.work в монорепах
            experimentalWorkspaceModule = true,
            -- Включает поддержку локальных модулей
            local_experimental = true,
          },
        },
      },
      ty = {
        enabled = true,
        on_attach = function(client, _)
          -- Отключаем диагностику (проверку типов ведет basedpyright, стиль — ruff)
          client.handlers["textDocument/publishDiagnostics"] = function() end
          client.server_capabilities.diagnosticProvider = nil

          -- Отключаем все лишнее, оставляя только completion и definition/references
          client.server_capabilities.hoverProvider = false
          client.server_capabilities.inlayHintProvider = false
          client.server_capabilities.renameProvider = false
          client.server_capabilities.codeActionProvider = false
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      },

      -- 2. BASEDPYRIGHT: Строгая типизация, документация, подсказки типов и рефакторинг
      basedpyright = {
        enabled = true,
        indexing = false,
        on_attach = function(client, _)
          -- Отключаем автодополнение и автоимпорты (это делает ty)
          client.server_capabilities.completionProvider = nil

          -- Отключаем навигацию, чтобы при нажатии gd/gr не выпадал выбор из двух серверов
          client.server_capabilities.definitionProvider = false
          client.server_capabilities.referencesProvider = false
          client.server_capabilities.implementationProvider = false
          client.server_capabilities.typeDefinitionProvider = false

          -- Форматирование отдаем Ruff
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      },

      -- 3. RUFF: Линтинг, автофиксы и форматирование
      ruff = {
        enabled = true,
        on_attach = function(client, _)
          -- Гарантируем, что Ruff не лезет в hover и автодополнение
          client.server_capabilities.hoverProvider = false
          client.server_capabilities.completionProvider = nil
        end,
      },
    },
  },
}
