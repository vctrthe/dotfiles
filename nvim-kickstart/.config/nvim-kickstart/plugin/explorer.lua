-- Space + e: Open/Close File Explorer (Neo-Tree)
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle reveal left<CR>", { desc = "Toggle File [E]xplorer" })

-- Space + s + F: Search all files, including hidden and gitignored files
vim.keymap.set("n", "<leader>sF", function()
  require("telescope.builtin").find_files { hidden = true, no_ignore = true }
end, { desc = '[S]earch all [Files] (incl. ignored)' })

-- Space + o: focus to explorer (open if closed), highlight active file
vim.keymap.set("n", "<leader>o", "<Cmd>Neotree focus reveal left<CR>", { desc = "F[o]cus explorer" })
