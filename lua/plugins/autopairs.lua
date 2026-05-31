return {
  {
    "windwp/nvim-autopairs",
    opts = {
      -- Разрешаем проверку деревьев Tree-sitter
      check_ts = true,
      ts_config = {
        python = { "string", "f_string" }, -- Включаем поддержку в строках python
      },
    },
    config = function(_, opts)
      local npairs = require("nvim-autopairs")
      local Rule = require("nvim-autopairs.rule")
      local cond = require("nvim-autopairs.conds")
      local ts_conds = require("nvim-autopairs.ts-conds")
      npairs.setup(opts)
      -- Добавляем специфичное правило для Python f-strings
      npairs.add_rules({
        Rule("{", "}", "python")
        -- Это условие проверяет, что мы находимся внутри узла строки в Python
            :with_pair(ts_conds.is_ts_node({ "string", "f_string", "string_content" }))
        -- Не дублировать, если закрывающая скобка уже есть
            :with_pair(cond.not_after_text("}")),
      })
    end,
  },
}
