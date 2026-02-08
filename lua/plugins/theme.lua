-- Динамическая загрузка темы. 
-- На Arch используется тема из Omarchy, на Mac или при отсутствии Omarchy - дефолтная.

local theme_path = vim.fn.expand("~/.config/omarchy/current/theme/neovim.lua")
local has_omarchy = vim.loop.fs_stat(theme_path)

if has_omarchy then
    -- Если файл есть, просто загружаем его
    return require("config.os").is_linux and dofile(theme_path) or {
        { "folke/tokyonight.nvim", opts = { style = "moon" } },
        { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight" } },
    }
else
    -- Фолбэк для Мака или если Омарчи нет
    return {
        { "folke/tokyonight.nvim", opts = { style = "moon" } },
        { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight" } },
    }
end
