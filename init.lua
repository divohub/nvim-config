-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.os").setup()
if os.getenv("SSH_CLIENT") ~= nil or os.getenv("SSH_TTY") ~= nil then
  -- Настраиваем OSC 52 как провайдер буфера обмена только для SSH
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
      ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
      ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
      ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
    },
  }
end

-- Связываем обычный yank (y) с системным буфером (+)
vim.opt.clipboard = "unnamedplus"
require("config.lazy")
require("config.commands")
