-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Центрирование экрана при переходе к следующему/предыдущему результату поиска
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result and center" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search result and center" })

-- Запуск кода через CodeRunner
vim.keymap.set("n", "<leader>r", ":RunCode<CR>", { desc = "Run Code" })

-- Быстрый доступ к конфигам Neovim
vim.keymap.set("n", "<leader>fc", function()
  require("telescope.builtin").find_files({
    cwd = vim.fn.stdpath("config"),
  })
end, { desc = "Find Config Files" })

-- Быстрый Live Grep по конфигам Neovim
vim.keymap.set("n", "<leader>sc", function()
  require("telescope.builtin").live_grep({
    cwd = vim.fn.stdpath("config"),
  })
end, { desc = "Search in Config Files (Grep)" })

-- Перемещение строк (через Alt + j/k)
vim.keymap.set("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move Up" })

-- Перемещение строк (просто стрелками, как мы договаривались)
vim.keymap.set("n", "<Down>", "<cmd>m .+1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<Up>", "<cmd>m .-2<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<Down>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<Up>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<Down>", ":m '>+1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<Up>", ":m '<-2<cr>gv=gv", { desc = "Move Up" })

-- Быстрое открытие списка git-ханков в quickfix
vim.keymap.set("n", "<leader>gq", "<cmd>GitHunks<cr>", { desc = "Git Hunks Quickfix" })

