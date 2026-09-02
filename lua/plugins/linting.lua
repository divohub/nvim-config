return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        markdownlint = {
          args = {
            "--config",
            vim.fn.expand("~/.config/nvim/.markdownlint.json"),
            "--",
          },
        },
        ["markdownlint-cli2"] = {
          args = {
            "--config",
            vim.fn.expand("~/.config/nvim/.markdownlint.json"),
            "--",
          },
        },
        pycodestyle = {
          args = {
            "--max-line-length=92",
          },
        },
      },
    },
  },
}
