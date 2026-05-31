return {
  {
    "CRAG666/code_runner.nvim",
    opts = {
      filetype = {
        c = {
          "cd $dir &&",
          "gcc $fileName -o $fileNameWithoutExt &&",
          "./$fileNameWithoutExt",
        },
        cpp = {
          "cd $dir &&",
          "g++ $fileName -o $fileNameWithoutExt &&",
          "./$fileNameWithoutExt",
        },
      },
    },
  },
}
