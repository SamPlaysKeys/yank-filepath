
local M = {}

function M.yank_filepath()
  local path = vim.api.nvim_buf_get_name(0)

  if path == nil or path == "" then
    vim.notify("Current buffer has no file path", vim.log.levels.WARN)
    return
  end

  vim.fn.setreg("+", path)
  vim.notify("Yanked filepath: " .. path)
end

function M.setup(opts)
  opts = opts or {}

  vim.api.nvim_create_user_command("YankFilepath", function()
    M.yank_filepath()
  end, {})

  if opts.keymap then
    vim.keymap.set("n", opts.keymap, M.yank_filepath, {
      desc = "Yank current file path",
    })
  end
end

return M
