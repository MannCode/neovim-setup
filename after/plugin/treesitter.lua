local ts = require('nvim-treesitter')

ts.setup {
	install_dir = vim.fn.stdpath('data') .. '/site'
}

ts.install { 'rust', 'c', 'cpp', 'python', 'vim', 'lua', 'v' }

-- 3. Enable Highlighting (The New Way)
-- This enables treesitter highlighting for ALL files automatically
-- Enable Highlighting (The Safe Way)
vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    local buf = vim.api.nvim_get_current_buf()
    local ft = vim.bo[buf].filetype
    
    -- Check if a parser exists for this filetype
    local has_parser, _ = pcall(vim.treesitter.get_parser, buf)
    
    if has_parser then
      vim.treesitter.start()
    end
  end,
})

-- 5. Enable Indentation (Experimental Plugin Feature)
vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
