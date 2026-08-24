return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
    opts = {
      heading = {
        -- Иконки перед заголовками вместо громоздких цветных плашек
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        signs = { "󰫎 " },
        -- Убираем цветную заливку во всю ширину экрана (background)
        backgrounds = {},
        -- Оставляем только красивый акцентный цвет текста
        foregrounds = {
          "RenderMarkdownH1",
          "RenderMarkdownH2",
          "RenderMarkdownH3",
          "RenderMarkdownH4",
          "RenderMarkdownH5",
          "RenderMarkdownH6",
        },
      },
      code = {
        style = "full",
        left_pad = 2,
        right_pad = 2,
      },
      checkbox = {
        enabled = true,
      },
    },
  },
}
