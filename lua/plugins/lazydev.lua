return {
  "folke/lazydev.nvim",
  ft = "lua", -- загружать только для lua файлов
  opts = {
    library = {
      -- Подключает типы LÖVE, когда видит глобальную переменную `love`
      { path = "luvit-meta/library", words = { "vim%.uv" } },
      { path = "love2d", words = { "love" } },
    },
  },
}
