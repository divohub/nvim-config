vim.api.nvim_create_user_command("Teaprc", function(opts)
  local pr_id = opts.args
  local out = vim.fn.system("tea pr rc " .. pr_id .. " -o json ")

  if vim.v.shell_error ~= 0 then
    vim.notify("Error: " .. out, vim.log.levels.ERROR)
    return
  end

  local ok, data = pcall(vim.json.decode, out)

  if not ok or not data then
    vim.notify("Error failed JSON parcing", vim.log.levels.ERROR)
    return
  end

  local list = {}
  for _, item in ipairs(data) do
    local lines = vim.split(item.body, "\n")
    local first_line = lines[1] or ""
    local display_text = string.format("[%s]: %s", item.reviewer or "unknown", first_line)

    if #lines > 1 then
      display_text = display_text .. " ... (multiline)"
    end

    table.insert(list, {
      filename = item.path,
      lnum = tonumber(item.line) or 1,
      text = display_text,
      user_data = item.body,
    })
  end
  vim.fn.setqflist(list)
  vim.cmd("copen")
end, { nargs = 1 })

local function show_full_comment()
  local qf_list = vim.fn.getqflist()
  local idx_cursor = vim.fn.line(".")
  local item = qf_list[idx_cursor]

  if not item or not item.user_data or item.user_data == "" then
    return
  end

  local lines = vim.split(item.user_data, "\r?\n")

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  vim.bo[buf].filetype = "markdown"

  local width = math.min(80, vim.o.columns - 10)

  local height = math.min(#lines, 15)

  local opts = {
    relative = "editor",
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    width = width,
    height = height,
    style = "minimal",
    border = "rounded",
  }
  local win = vim.api.nvim_open_win(buf, true, opts)
  vim.wo[win].wrap = true

  vim.keymap.set("n", "q", ":q<CR>", { buffer = buf, silent = true, nowait = true })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function()
    vim.keymap.set("n", "<leader>C", show_full_comment, { buffer = true, desc = "View Full PR Comment" })
  end,
})
