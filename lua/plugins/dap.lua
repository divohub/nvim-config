return {
  {
    "rcarriga/nvim-dap-ui",
    config = function(_, opts)
      local dapui = require("dapui")
      dapui.setup(opts)
    end,
  },
}
