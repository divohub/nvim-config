# Neovim Configuration Guide for AI Agents

Этот файл содержит описание структуры, ключевых настроек и кастомных интеграций данной конфигурации Neovim. AI-агенты должны использовать его как руководство при внесении изменений.

## 📌 Общая информация
* **Базовый дистрибутив**: [LazyVim](https://lazyvim.github.io/)
* **Менеджер плагинов**: `lazy.nvim`
* **Основная цветовая схема**: `flexoki` (kepano/flexoki-neovim)

---

## 📂 Структура каталогов
* [`init.lua`](file:///home/divo/.config/nvim/init.lua) — Точка входа. Настраивает OSC 52 для SSH-сессий и буфер обмена `unnamedplus`.
* [`lua/config/`](file:///home/divo/.config/nvim/lua/config/) — Базовые настройки:
  * [`os.lua`](file:///home/divo/.config/nvim/lua/config/os.lua) — Детекция операционной системы (`_G.OS`).
  * [`options.lua`](file:///home/divo/.config/nvim/lua/config/options.lua) — Опции Neovim (шрифты, проверка орфографии, буфер обмена).
  * [`keymaps.lua`](file:///home/divo/.config/nvim/lua/config/keymaps.lua) — Глобальные горячие клавиши.
  * [`lazy.lua`](file:///home/divo/.config/nvim/lua/config/lazy.lua) — Инициализация плагинов.
* [`lua/plugins/`](file:///home/divo/.config/nvim/lua/plugins/) — Кастомные плагины и переопределения LazyVim.
* [`plugin/after/transparency.lua`](file:///home/divo/.config/nvim/plugin/after/transparency.lua) — Скрипт для обеспечения прозрачности фона UI.

---

## ⚙️ Важные системные настройки (Options)
* **Номера строк**: Относительные номера отключены (`vim.opt.relativenumber = false`).
* **Буфер обмена**: Системный буфер обмена синхронизирован (`vim.opt.clipboard = "unnamedplus"`).
* **Локализация и раскладка**:
  * Включена проверка орфографии для русского и английского языков (`vim.opt.spelllang = { "en", "ru" }`).
  * Настроен `langmap` для поддержки команд нормального режима при русской раскладке клавиатуры.

---

## 🔌 Ключевые плагины и кастомизации

### 1. Obsidian Integration
* **Файлы**: [`obsidian.lua`](file:///home/divo/.config/nvim/lua/plugins/obsidian.lua) и [`obsidian-compat.lua`](file:///home/divo/.config/nvim/lua/plugins/obsidian-compat.lua)
* **Vault Path**: `/home/divo/Documents/obsidiane-private/`
* **Особенности**:
  * LSP-сервер `marksman` отключен внутри директории `obsidiane-private`, чтобы избежать конфликтов при генерации ссылок.
  * Настроена автоподстановка ссылок и тегов через `blink.cmp` (используя `blink.compat`).
  * Шаблоны располагаются в `91 - Templates`, вложения — в `99 - Data`.

### 2. Поддержка русской раскладки
* **Файлы**: [`langmap.lua`](file:///home/divo/.config/nvim/lua/plugins/langmap.lua) и [`flash-ru.lua`](file:///home/divo/.config/nvim/lua/plugins/flash-ru.lua)
* **Особенности**:
  * Используется `langmapper.nvim`.
  * Реализован кастомный патч для `flash.nvim` в [`flash-ru.lua`](file:///home/divo/.config/nvim/lua/plugins/flash-ru.lua), который транслитерирует вводимые русские символы в английские для работы меток прыжков (jump labels) без переключения раскладки.

### 3. Темы и горячая перезагрузка (Hotreload)
* **Файлы**: [`theme.lua`](file:///home/divo/.config/nvim/lua/plugins/theme.lua), [`all-themes.lua`](file:///home/divo/.config/nvim/lua/plugins/all-themes.lua), [`omarchy-theme-hotreload.lua`](file:///home/divo/.config/nvim/lua/plugins/omarchy-theme-hotreload.lua)
* **Особенности**:
  * Основная тема `flexoki`.
  * Другие популярные темы загружаются лениво (`lazy = true`), чтобы быть доступными для горячей перезагрузки через автокоманду `LazyReload` в [`omarchy-theme-hotreload.lua`](file:///home/divo/.config/nvim/lua/plugins/omarchy-theme-hotreload.lua).
  * При перезагрузке тем автоматически применяется прозрачность через [`transparency.lua`](file:///home/divo/.config/nvim/plugin/after/transparency.lua).

### 4. Code Runner (Запуск кода)
* **Файлы**: [`code_runner.lua`](file:///home/divo/.config/nvim/lua/plugins/code_runner.lua)
* **Особенности**:
  * Настроен запуск C (`gcc`) и C++ (`g++`) файлов.
  * Горячая клавиша: `<leader>r` вызывает `:RunCode`.

### 5. Помодоро-таймер
* **Файлы**: [`pomodoro.lua`](file:///home/divo/.config/nvim/lua/plugins/pomodoro.lua)
* **Особенности**:
  * Используется плагин `pomo.nvim`.
  * Доступны команды `:TimerStart`, `:TimerRepeat`, `:TimerSession`.

### 6. Форматирование и линтинг
* **LSP**: [`lsp.lua`](file:///home/divo/.config/nvim/lua/plugins/lsp.lua)
  * Настройки `clangd` для C/C++ (включая Inlay Hints и switch header/source по `<leader>ch`).
  * Настройки `ruff` для Python (ограничение длины строки 80 символов для LSP, игнорирование `E501`).
* **Formatter**: [`conform.lua`](file:///home/divo/.config/nvim/lua/plugins/conform.lua)
  * `ruff_format` настроен с длиной строки 120 символов (`--line-length 120`).
* **Linter**: [`linting.lua`](file:///home/divo/.config/nvim/lua/plugins/linting.lua)
  * Для Markdown (`markdownlint`) отключены правила MD013, MD007, MD022, MD029, MD032.
  * Конфигурационный файл линтера: [`.markdownlint.json`](file:///home/divo/.config/nvim/.markdownlint.json).
  * Для Python (`pycodestyle`) задан лимит длины строки 92 символа.

---

## ⌨️ Ключевые горячие клавиши (Keymaps)
* **Навигация при поиске**: `n` -> `nzzzv`, `N` -> `Nzzzv` (переход к следующему/предыдущему результату с центрированием экрана).
* **Конфигурация Neovim**:
  * `<leader>fc` — найти файлы конфигурации Neovim через Telescope.
  * `<leader>sc` — live grep по файлам конфигурации Neovim.
* **Перемещение строк**:
  * `Alt + j` / `Alt + k` — сдвинуть строку или выделенный блок вниз/вверх.
  * `Down` / `Up` — аналогичный сдвиг строк (работает в normal, insert и visual режимах).
