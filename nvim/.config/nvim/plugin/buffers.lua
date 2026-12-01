-- Navigasi buffer ala tab editor
vim.keymap.set("n", "<S-h>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous Buffer" })
vim.keymap.set("n", "<S-l>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next Buffer" })
vim.keymap.set("n", "<leader>bp", "<Cmd>BufferLinePick<CR>", { desc = "[B]uffer [P]ick" })
vim.keymap.set("n", "<leader>bd", "<Cmd>bdelete<CR>", { desc = "[B]uffer [D]elete" })
vim.keymap.set("n", "<leader>bo", "<Cmd>BufferLineCloseOthers<CR>", { desc = "[B]uffer: close [O]thers" })
vim.keymap.set("n", "<A-,>", "<Cmd>BufferLineMovePrev<CR>", { desc = "Move tab to left" })
vim.keymap.set("n", "<A-.>", "<Cmd>BufferLineMoveNext<CR>", { desc = "Move tab to right" })
