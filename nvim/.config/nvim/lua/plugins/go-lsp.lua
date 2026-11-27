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
    },
  },
}
