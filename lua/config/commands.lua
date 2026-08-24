vim.api.nvim_create_user_command("Teaprc", function(opts)
  local pr_id = opts.args
  local out = vim.fn.system("tea pr rc " .. pr_id .. " -o json ")
  local list = {}

  for _, item in ipairs(vim.json.decode(out)) do
    table.insert(list, {
      filename = item.path,
      lnum = tonumber(item.line),
      text = item.body:match("[^\r\n]+"),
    })
  end
  vim.fn.setqflist(list)
  vim.cmd("copen")
end, { nargs = 1 })

vim.api.nvim_create_user_command("GitHunks", function(opts)
  local target = opts.args ~= "" and opts.args or "all"
  local ok, gitsigns = pcall(require, "gitsigns")
  if ok then
    gitsigns.setqflist(target, { open = true })
  else
    vim.notify("gitsigns.nvim is not loaded", vim.log.levels.ERROR)
  end
end, {
  nargs = "?",
  complete = function()
    return { "all", "attached", "0" }
  end,
  desc = "Open quickfix list with git hunks (all, attached, or 0)",
})

