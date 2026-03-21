require("codeium").setup({})
	vim.lsp.config('asm_lsp', {})
	vim.lsp.enable('asm_lsp')

require('codeium.virtual_text').set_statusbar_refresh(function()
	require('lualine').refresh()
end)
