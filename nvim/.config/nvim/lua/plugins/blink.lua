return {
  {
    "saghen/blink.cmp",
    optional = true,
    opts = function(_, opts)
      opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
        list = {
          selection = {
            -- Ничего не выделено при открытии меню (Enter не мешает)
            preselect = false,
            auto_insert = false,
          },
        },
        ghost_text = {
          enabled = true,
          show_without_selection = true,
        },
      })

      opts.keymap = {
        -- Стандартный пресет: Ctrl+n / Ctrl+p листают список, Tab прыгает по сниппетам
        preset = "default",

        -- Enter вставляет вариант ТОЛЬКО если вы сами выделили его через Ctrl+n / Ctrl+p.
        -- В противном случае просто делает перенос строки.
        ["<CR>"] = { "accept", "fallback" },

        -- Ctrl+y вставит выбранный вариант, а если ничего не выделено —
        -- сам выберет первый пункт из списка и сразу подставит его!
        ["<C-y>"] = { "select_and_accept", "fallback" },
      }
    end,
  },
}
