-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Antigravity CLI (agy) keymaps
local agy_bin = vim.fn.expand("~/.local/bin/agy")

local function open_agy(args, id)
  local cmd = { agy_bin }
  for _, a in ipairs(args or {}) do
    table.insert(cmd, a)
  end
  Snacks.terminal(cmd, {
    id = id or "agy",
    win = {
      position = "right",
      width = 0.42,
    },
  })
end

vim.keymap.set("n", "<leader>aa", function()
  open_agy({}, "agy")
end, { desc = "Toggle Antigravity CLI" })

vim.keymap.set({ "n", "t" }, "<M-a>", function()
  open_agy({}, "agy")
end, { desc = "Toggle Antigravity CLI" })

vim.keymap.set("n", "<leader>ac", function()
  open_agy({ "-c" }, "agy-continue")
end, { desc = "Antigravity: Continue last chat" })

vim.keymap.set("n", "<leader>af", function()
  local file = vim.fn.expand("%:.")
  if file == "" then
    open_agy({}, "agy")
    return
  end
  open_agy({ "-i", "Check the file " .. file }, "agy-file")
end, { desc = "Antigravity: Ask about current file" })

vim.keymap.set("v", "<leader>as", function()
  local file = vim.fn.expand("%:.")
  local start_line = vim.fn.line("v")
  local end_line = vim.fn.line(".")
  if start_line > end_line then
    start_line, end_line = end_line, start_line
  end
  open_agy({
    "-i",
    string.format("Check %s lines %d-%d", file, start_line, end_line),
  }, "agy-selection")
end, { desc = "Antigravity: Ask about selection" })
