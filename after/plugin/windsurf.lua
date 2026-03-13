require("codeium").setup({})

require('codeium.virtual_text').set_statusbar_refresh(function()
	require('lualine').refresh()
end)
