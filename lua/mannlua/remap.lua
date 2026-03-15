vim.g.mapleader = " "

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>tt", "<cmd>Telescope<cr>")
vim.keymap.set("n", "<leader>tf", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>tb", "<cmd>Telescope buffers<cr>")
vim.keymap.set("n", "<leader>", "<cmd>WhichKey '<Space>'<cr>")

vim.keymap.set("n", "<leader>w", "<C-w>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

vim.keymap.set('n', '<leader>oh', ':edit ~/.config/nvim/lua/mannlua/maphelp.txt<CR>', { desc = "Key mapping help" })
vim.keymap.set('n', '<leader>oi', ':edit ~/.config/nvim/init.lua<CR>', { desc = "init Config" })
vim.keymap.set('n', '<leader>op', ':edit ~/.config/nvim/lua/mannlua/plugins.lua<CR>', { desc = "Plugins" })
vim.keymap.set('n', '<leader>or', ':edit ~/.config/nvim/lua/mannlua/remap.lua<CR>', { desc = "Plugins" })
vim.keymap.set('n', '<leader>ol', ':edit ~/.config/nvim/after/plugin/lspConfig.lua<CR>', { desc = "LSP config" })
vim.keymap.set('n', '<leader>ot', ':edit ~/.config/nvim/after/plugin/treesitter.lua<CR>', { desc = "TreeSitter Hilighting config" })
vim.keymap.set('n', '<leader>os', ':edit ~/.config/nvim/after/plugin/snacks.lua<CR>', { desc = "Snacks config" })

local run_term_buf = nil

