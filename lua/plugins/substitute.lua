return {
  "gbprod/substitute.nvim",
  opts = {},
  config = function(_, opts)
    require("substitute").setup(opts)

    -- Правильные функции для Exchange (Обмена)
    -- В нормальном режиме (например, нажмешь cxw чтобы выделить слово для обмена)
    vim.keymap.set("n", "cx", require("substitute.exchange").operator, { desc = "Exchange operator" })
    -- Для обмена целой строки (cxx)
    vim.keymap.set("n", "cxx", require("substitute.exchange").line, { desc = "Exchange line" })
    -- В визуальном режиме (выделил -> нажал cx)
    vim.keymap.set("x", "cx", require("substitute.exchange").visual, { desc = "Exchange visual" })
    -- Отмена выделения (если передумал)
    vim.keymap.set("n", "cxc", require("substitute.exchange").cancel, { desc = "Exchange cancel" })
  end,
}
