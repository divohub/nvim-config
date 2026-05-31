return
{
  'mg979/vim-visual-multi',
  init = function()
    vim.g.VM_default_mappings = 0
    vim.g.VM_maps = {
      ["Find Under"] = "<C-n>",         -- Выделить слово под курсором (как в VS Code)
      ["Find Subword Under"] = "<C-n>", -- То же самое для подстроки
      ["Select All"] = "<C-a>",         -- Выделить все вхождения
      ["Add Cursor Down"] = "<C-Down>", -- Курсор вниз
      ["Add Cursor Up"] = "<C-Up>",     -- Курсор вверх
      ["Go Next"] = "]",                -- Следующее вхождение
      ["Go Prev"] = "[",                -- Предыдущее вхождение
    }
    vim.g.VM_add_cursor_at_pos_no_mappings = 1
  end,
}
