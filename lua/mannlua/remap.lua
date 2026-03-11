vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex) 

--vim.keymap.set("n", "<leader>r", "<cmd>Ranger<cr>")
vim.keymap.set("n", "<leader>r", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>t", "<cmd>NERDTreeToggle<cr>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
