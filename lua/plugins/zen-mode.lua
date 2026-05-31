return {
  "folke/zen-mode.nvim",
  cmd = "ZenMode",
  opts = {
    window = {
      backdrop = 0.95,
      width = 120, -- width of the Zen window
      height = 1, -- height of the Zen window
      options = {
        signcolumn = "no", -- disable signcolumn
        number = false, -- disable number column
        relativenumber = false, -- disable relative numbers
        cursorline = false, -- disable cursorline
        cursorcolumn = false, -- disable cursor column
        foldcolumn = "0", -- disable fold column
        list = false, -- disable whitespace characters
      },
    },
    plugins = {
      options = {
        enabled = true,
        ruler = false,
        showcmd = false,
      },
      twilight = { enabled = false }, -- set to true if you also use folke/twilight.nvim
      gitsigns = { enabled = false },
      tmux = { enabled = true }, -- disables the tmux statusline when Zen mode is on
    },
    on_close = function()
      -- Принудительно возвращаем отображение панели вкладок (bufferline) после выхода
      vim.o.showtabline = 2
      vim.cmd("redrawtabline")
      vim.cmd("redrawstatus")
    end,
  },
  keys = {
    { "<leader>z", "<cmd>ZenMode<cr>", desc = "Toggle Zen Mode" },
  },
}
