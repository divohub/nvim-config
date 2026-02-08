return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    "folke/snacks.nvim",
  },
  event = "VeryLazy",
  config = function()
    -- Настройка для работы с внешним процессом opencode (Claude Code).
    -- Мы отключаем провайдер (provider = false), чтобы плагин не пытался сам открывать терминал.
    -- Он будет автоматически искать уже запущенный процесс 'opencode --port' в текущей директории.

    ---@type opencode.Opts
    vim.g.opencode_opts = {
      provider = false, -- Отключаем автоматический запуск терминала
      events = {
        reload = true, -- Авто-перезагрузка файлов при изменениях от ИИ
      },
    }

    local opencode = require("opencode")

    -- Умный запрос: берет выделение или слово под курсором и отправляет в opencode
    local function ask_opencode()
      -- Мы вызываем get_port(false), чтобы плагин НЕ пытался запускать сервер,
      -- если он не найден. Вместо этого мы получим ошибку или статус.
      require("opencode.cli.server").get_port(false):next(function()
        opencode.ask("@this: ", { submit = true })
      end):catch(function()
        vim.notify("opencode не запущен! Запустите 'opencode --port' в терминале.", vim.log.levels.ERROR)
      end)
    end

    -- <C-a> в нормальном и визуальном режиме для вопроса
    vim.keymap.set({ "n", "x" }, "<C-a>", ask_opencode, { desc = "Ask opencode" })

    -- <C-.> для быстрого скрытия/показа окна (если используется встроенный терминал)
    vim.keymap.set({ "n", "t" }, "<C-.>", function()
      pcall(opencode.toggle)
    end, { desc = "Toggle opencode" })

    -- 'go' как оператор (например, goip - отправить абзац)
    vim.keymap.set({ "n", "x" }, "go", function()
      return opencode.operator("@this ")
    end, { expr = true, desc = "Send range to opencode" })

    -- Переназначаем стандартные <C-a> и <C-x> на + и -, чтобы не терять инкремент/декремент
    vim.keymap.set("n", "+", "<C-a>", { desc = "Increment", noremap = true })
    vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement", noremap = true })

    -- Команда для проверки, видит ли Neovim процесс opencode
    vim.api.nvim_create_user_command("OpencodeStatus", function()
      local ok, server = pcall(require("opencode.cli.server").find_server_in_nvim_cwd)
      if ok and server then
        vim.notify("opencode найден! Порт: " .. server.port .. ", PID: " .. server.pid, vim.log.levels.INFO)
      else
        vim.notify("opencode не найден в текущей директории. Убедитесь, что он запущен как 'opencode --port'", vim.log.levels.WARN)
      end
    end, {})
  end,
}
