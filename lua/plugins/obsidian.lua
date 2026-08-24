return {
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = true,
  ft = "markdown",
  cmd = {
    "ObsidianOpen",
    "ObsidianNew",
    "ObsidianQuickSwitch",
    "ObsidianTags",
    "ObsidianSearch",
    "ObsidianLink",
    "ObsidianLinkNew",
    "ObsidianLinks",
    "ObsidianExtractNote",
    "ObsidianWorkspace",
    "ObsidianPasteImg",
    "ObsidianRename",
    "ObsidianTemplate",
    "ObsidianToday",
    "ObsidianTomorrow",
    "ObsidianYesterday",
    "ObsidianDailies",
  },
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  event = {
    "BufReadPre " .. vim.fn.expand("~") .. "/Documents/obsidiane-private/*.md",
    "BufNewFile " .. vim.fn.expand("~") .. "/Documents/obsidiane-private/*.md",
  },
  keys = {
    { "<leader>of", "<cmd>ObsidianQuickSwitch<CR>", desc = "Find Note (Obsidian)" },
    { "<leader>os", "<cmd>ObsidianSearch<CR>", desc = "Search Text (Obsidian)" },
    { "<leader>on", "<cmd>ObsidianNew<CR>", desc = "New Note (Obsidian)" },
    { "<leader>ot", "<cmd>ObsidianTemplate<CR>", desc = "Insert Template (Obsidian)" },
    { "<leader>ob", "<cmd>ObsidianBacklinks<CR>", desc = "Show Backlinks" },
    { "<leader>oi", "<cmd>ObsidianPasteImg<CR>", desc = "Paste Image from Clipboard" },
    { "<leader>odt", "<cmd>ObsidianToday<CR>", desc = "Open Today's Daily Note" },
    {
      "gx",
      function()
        local line = vim.api.nvim_get_current_line()
        -- Извлекаем только то, что внутри круглых или двойных квадратных скобок
        local path = line:match("%(([^%)]+)%)") or line:match("%[%[([^%|%]]+)%]%]")

        if path then
          -- Убираем возможный восклицательный знак (для картинок) и пробелы
          path = path:gsub("^!", "")

          local obsidian = require("obsidian")
          local client = obsidian.get_client()
          local full_path = client.dir.filename .. "/" .. path

          -- Если такой файл существует на диске — открываем его принудительно через open
          if vim.fn.filereadable(full_path) == 1 then
            vim.fn.jobstart({ "open", full_path })
            return
          end
        end

        -- Если это была не внутренняя ссылка, пробуем штатный ObsidianFollowLink
        local ok = pcall(vim.cmd, "ObsidianFollowLink")
        if not ok then
          -- Последний шанс: стандартный gx Neovim (для обычных URL)
          vim.cmd("normal! gx")
        end
      end,
      desc = "Follow Link (Image/URL)",
    },
  },
  dependencies = {
    -- Required.
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  opts = {
    workspaces = {
      {
        name = "personal",
        path = vim.fn.expand("~") .. "/Documents/obsidiane-private/",
      },
    },

    -- Настройка ежедневных заметок (Daily Notes)
    daily_notes = {
      folder = "92 - Timestamps",
      date_format = "%Y/%m-%B/%Y-%m-%d-%A",
      alias_format = "%B %-d, %Y",
      default_tags = { "daily-notes" },
      template = "Template Daily Nvim.md",
    },

    -- Настройка шаблонов
    templates = {
      folder = "91 - Templates",
      date_format = "%Y-%m-%d-%A",
      time_format = "%H:%M",
      -- Дополнительные переменные для подстановки Templater
      substitutions = {
        ["tp.file.title"] = function()
          return vim.fn.expand("%:t:r")
        end,
        ["tp.date.now(\"YYYY-MM-DD\")"] = function()
          return os.date("%Y-%m-%d")
        end,
        ["tp.date.now(\"YYYY\", -1)"] = function()
          return os.date("%Y", os.time() - 86400)
        end,
        ["tp.date.now(\"MM-MMMM\", -1)"] = function()
          return os.date("%m-%B", os.time() - 86400)
        end,
        ["tp.date.now(\"YYYY-MM-DD-dddd\", -1)"] = function()
          return os.date("%Y-%m-%d-%A", os.time() - 86400)
        end,
        ["tp.date.now(\"YYYY\", 1)"] = function()
          return os.date("%Y", os.time() + 86400)
        end,
        ["tp.date.now(\"MM-MMMM\", 1)"] = function()
          return os.date("%m-%B", os.time() + 86400)
        end,
        ["tp.date.now(\"YYYY-MM-DD-dddd\", 1)"] = function()
          return os.date("%Y-%m-%d-%A", os.time() + 86400)
        end,
      },
    },

    -- Кастомизация ID (имени файла) для новых заметок
    note_id_func = function(title)
      if title ~= nil then
        return title
      else
        local suffix = ""
        for _ = 1, 4 do
          suffix = suffix .. string.char(math.random(65, 90))
        end
        return tostring(os.date("%Y%m%d")) .. "-" .. suffix
      end
    end,

    -- Отключаем встроенные уведомления об ошибках в YAML
    log_level = vim.log.levels.ERROR,

    -- Принудительно заставляем плагин использовать telescope
    picker = {
      name = "telescope.nvim",
      note_mappings = {
        new = "<C-x>",
        insert_link = "<C-l>",
      },
      tag_mappings = {
        tag_note = "<C-x>",
        insert_tag = "<C-l>",
      },
    },

    -- Игнорируем ошибки парсинга тегов из специфичных файлов
    disable_frontmatter = function(filename)
      return true
    end,

    -- Делаем так, чтобы ссылки генерировались в классическом стиле Obsidian
    wiki_link_func = function(opts)
      local target = opts.id
      if target == nil then
        target = opts.label
      end
      if target == nil then
        target = ""
      end

      if opts.anchor then
        target = target .. "#" .. opts.anchor.header
      elseif opts.block then
        target = target .. "#^" .. opts.block.id
      end

      if opts.label and opts.label ~= opts.id and opts.label ~= target then
        return string.format("[[%s|%s]]", target, opts.label)
      else
        return string.format("[[%s]]", target)
      end
    end,

    -- Функция для открытия внешних URL ссылок через gx
    follow_url_func = function(url)
      vim.ui.open(url)
    end,

    -- Функция для открытия изображений
    follow_img_func = function(img)
      -- img — это объект obsidian.Path. .filename даст полный путь
      local path = tostring(img)
      vim.fn.jobstart({ "open", path })
    end,

    -- Настройка парсинга frontmatter
    note_frontmatter_func = function(note)
      return {}
    end,

    -- Настройка вложений (картинок)
    attachments = {
      img_folder = "99 - Data",
      img_name_func = function()
        return string.format("image-%s", os.date("%Y%m%d%H%M%S"))
      end,
    },

    -- see below for full list of options 👇
  },
}
