vim.g.mapleader = " "

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex) 
vim.keymap.set("n", "<leader>t", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>", "<cmd>WhichKey '<Space>'<cr>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

vim.keymap.set('n', '<leader>oh', ':edit ~/.config/nvim/lua/mannlua/maphelp.txt<CR>', { desc = "Key mapping help" })
vim.keymap.set('n', '<leader>oi', ':edit ~/.config/nvim/init.lua<CR>', { desc = "init Config" })
vim.keymap.set('n', '<leader>op', ':edit ~/.config/nvim/lua/mannlua/plugins.lua<CR>', { desc = "Plugins" })
vim.keymap.set('n', '<leader>ol', ':edit ~/.config/nvim/after/plugin/lspConfig.lua<CR>', { desc = "LSP config" })
vim.keymap.set('n', '<leader>ot', ':edit ~/.config/nvim/after/plugin/treesitter.lua<CR>', { desc = "TreeSitter Hilighting config" })

local run_term_buf = nil

vim.keymap.set("n", "<leader>r", function()

    local file = vim.fn.expand("%:p")
    local ext = vim.fn.expand("%:e")

    vim.cmd("write")

    local runners = {
        py = "python3",
        v  = "v run",
        js = "node",
        sh = "bash",
        go = "go run",
    }

    local cmd = nil

    if runners[ext] then
        cmd = runners[ext] .. " " .. file
    elseif vim.fn.executable(file) == 1 then
        cmd = file
    else
        print("file not executable")
        return
    end

    -- create terminal if needed
    if not run_term_buf or not vim.api.nvim_buf_is_valid(run_term_buf) then
        vim.cmd("belowright split | horizontal resize 10 | terminal")
        run_term_buf = vim.api.nvim_get_current_buf()
    end


    -- check if terminal window exists
    local win = vim.fn.bufwinid(run_term_buf)

    if win == -1 then
        -- window closed → reopen
        vim.cmd("belowright split | horizontal resize 10")
        vim.cmd("buffer " .. run_term_buf)
    else
        -- window open → focus it
        vim.api.nvim_set_current_win(win)
    end

    
    -- enter terminal mode
    vim.cmd("startinsert")

    local job_id = vim.b[run_term_buf].terminal_job_id
    if not job_id then return end

    -- stop running program (safe even if nothing running)
    -- vim.fn.chansend(job_id, "\003")


    -- run command
    vim.defer_fn(function()
        pcall(vim.fn.chansend, job_id, cmd .. "\n")
    end, 120)

end, { desc = "Run current file" })
