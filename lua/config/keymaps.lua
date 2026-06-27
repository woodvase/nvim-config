-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>t", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle terminal" })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-N>", { desc = "Exit terminal mode" })

local function tmap(key, target)
  vim.keymap.set("t", key, "<C-\\><C-N>" .. target, { desc = "Go to window " .. target })
end
tmap("<C-h>", "<C-w>h")
tmap("<C-j>", "<C-w>j")
tmap("<C-k>", "<C-w>k")
tmap("<C-l>", "<C-w>l")

require("which-key").add({ { "<leader>y", group = "yank" } })

vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Copy full path" })

vim.keymap.set("n", "<leader>yr", function()
  local path = vim.fn.expand("%")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Copy relative path" })
