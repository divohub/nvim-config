return {
  -- Отключаем встроенный LSP сервер marksman только для Obsidian vault,
  -- потому что он конфликтует с obsidian.nvim и генерирует ссылки с дефисами.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        marksman = {
          root_dir = function(...)
            local util = require("lspconfig.util")
            local path = select(1, ...)
            
            -- В Neovim 0.10+ это может быть число (ID буфера)
            if type(path) == "number" then
              path = vim.api.nvim_buf_get_name(path)
            end
            
            -- Защита от nil: если path всё еще не строка (например пусто), возвращаем стандартное поведение
            if type(path) ~= "string" then
              return util.root_pattern(".git", ".marksman.toml")(vim.fn.getcwd())
            end
            
            -- Если путь содержит вашу папку с Обсидианом, отключаем сервер (возвращаем nil)
            if path:match("obsidiane%-private") then
              return nil
            end
            
            return util.root_pattern(".git", ".marksman.toml")(path)
          end,
        },
      },
    },
  },

  -- Подключаем obsidian.nvim к новому автокомплиту blink.cmp, который используется в свежем LazyVim
  {
    "saghen/blink.compat",
    version = "*",
    lazy = true,
    opts = {},
  },
  {
    "saghen/blink.cmp",
    dependencies = { "saghen/blink.compat" },
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      opts.sources.providers = opts.sources.providers or {}
      
      opts.sources.providers.obsidian = { name = "obsidian", module = "blink.compat.source" }
      opts.sources.providers.obsidian_new = { name = "obsidian_new", module = "blink.compat.source" }
      opts.sources.providers.obsidian_tags = { name = "obsidian_tags", module = "blink.compat.source" }

      -- Добавляем obsidian в список автокомплита для Markdown файлов
      if type(opts.sources.default) == "table" then
        vim.list_extend(opts.sources.default, { "obsidian", "obsidian_new", "obsidian_tags" })
      end
    end,
  },
}
