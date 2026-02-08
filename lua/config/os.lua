local M = {}

local uname = vim.uv.os_uname()
M.name = uname.sysname
M.is_mac = M.name == "Darwin"
M.is_linux = M.name == "Linux"

function M.setup()
    -- Глобальная переменная для удобства в других файлах
    _G.OS = M
end

return M
