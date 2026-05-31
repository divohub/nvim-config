return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ruff_format = {
          args = { "format", "--line-length", "120", "--stdin-filename", "$FILENAME", "-" },
        },
      },
    },
  },
}
