return {
  "folke/flash.nvim",
  config = function(_, opts)
    -- Сначала вызываем стандартный setup
    require("flash").setup(opts)

    -- "Патчим" функцию проверки прыжка (check_jump), чтобы она понимала русскую раскладку
    local state = require("flash.state")
    local orig_check_jump = state.check_jump
    
    state.check_jump = function(self, pattern)
      if not self.visible then return end
      
      local chars = vim.fn.strchars(pattern)
      if chars == 0 then return orig_check_jump(self, pattern) end
      
      -- Берем последний введенный символ
      local label = vim.fn.strcharpart(pattern, chars - 1, 1)
      
      -- Таблица маппинга русских букв в английские
      local ru_to_en = {
        ["й"]="q", ["ц"]="w", ["у"]="e", ["к"]="r", ["е"]="t", ["н"]="y", ["г"]="u", ["ш"]="i", ["щ"]="o", ["з"]="p", ["х"]="[", ["ъ"]="]",
        ["ф"]="a", ["ы"]="s", ["в"]="d", ["а"]="f", ["п"]="g", ["р"]="h", ["о"]="j", ["л"]="k", ["д"]="l", ["ж"]=";", ["э"]="'",
        ["я"]="z", ["ч"]="x", ["с"]="c", ["м"]="v", ["и"]="b", ["т"]="n", ["ь"]="m", ["б"]=",", ["ю"]="."
      }
      
      local lower_label = label:lower()
      local mapped = ru_to_en[lower_label]
      
      if mapped then
        -- Если исходный символ был заглавным, делаем маппинг тоже заглавным
        if label ~= lower_label then
          mapped = mapped:upper()
        end
        
        -- Подменяем последнюю русскую букву на английскую для проверки лейблов
        local prefix = vim.fn.strcharpart(pattern, 0, chars - 1)
        local mapped_pattern = prefix .. mapped
        
        -- Сначала пробуем прыгнуть по английскому лейблу
        if orig_check_jump(self, mapped_pattern) then
          return true
        end
      end
      
      -- Если не получилось (или это не русская буква), проверяем оригинальный паттерн
      return orig_check_jump(self, pattern)
    end
  end
}
