return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      -- Добавляем prettier в список форматтеров для markdown
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.markdown = { "prettier" }

      -- Настраиваем сам prettier, чтобы он всегда переносил строки
      opts.formatters = opts.formatters or {}
      opts.formatters.prettier = {
        prepend_args = { "--prose-wrap", "always", "--print-width", "80" },
      }
    end,
  },
}
