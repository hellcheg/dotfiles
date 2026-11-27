return {
  {
    "folke/snacks.nvim",
    config = function(_, opts)
      require("snacks").setup(opts)

      local function set_snacks_colors()
        local hls = {
          -- Заигноренные (.gitignore) — серые
          SnacksPickerPathIgnored = { fg = "#6e738d" },
          SnacksPickerGitStatusIgnored = { fg = "#6e738d" },

          -- Скрытые файлы (с точкой) — обычный цвет текста, чтобы не были тусклыми при включении
          SnacksPickerPathHidden = { link = "Normal" },

          -- Неотслеживаемые (Untracked, новые файлы) — зелёные
          SnacksPickerGitStatusUntracked = { fg = "#a6da95" },

          -- Добавленные в индекс (Staged, готовы к коммиту) — ярко-зелёные
          SnacksPickerGitStatusStaged = { fg = "#a6da95", bold = true },
          SnacksPickerGitStatusAdded = { fg = "#a6da95" },

          -- Изменённые (Modified) — жёлтые
          SnacksPickerGitStatusModified = { fg = "#eed49f" },

          -- Удалённые (Deleted) — красные
          SnacksPickerGitStatusDeleted = { fg = "#ed8796" },
        }

        for group, color in pairs(hls) do
          vim.api.nvim_set_hl(0, group, color)
        end
      end

      set_snacks_colors()
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = set_snacks_colors,
      })
    end,
  },
}
