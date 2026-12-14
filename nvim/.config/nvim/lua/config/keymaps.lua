-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Space k: lazydocker in a floating window (same style as lazygit)
-- Only registered when lazydocker is installed.
if vim.fn.executable("lazydocker") == 1 then
  vim.keymap.set("n", "<leader>k", function()
    Snacks.terminal.toggle("lazydocker", { win = { style = "lazygit" } })
  end, { desc = "Lazydocker" })
end
