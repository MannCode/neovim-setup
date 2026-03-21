local function setup_lsp()
	local mason_status, mason = pcall(require, "mason")
	local m_lsp_status, m_lspconfig = pcall(require, "mason-lspconfig")
	local lspconfig_status = pcall(require, "lspconfig")

	if not (mason_status and m_lsp_status and lspconfig_status) then
		print("LSP Plugins not found. Run :PlugInstall, then restart Neovim.")
		return
	end

	-- Initialize Mason
	mason.setup()

    vim.diagnostic.config({
        virtual_text = false, -- Displays diagnostics as virtual text
        signs = true,        -- Shows signs in the sign column
        underline = true,    -- Underlines the diagnostic
        update_in_insert = false, -- Set to true to update while typing
    })

	-- Initialize Mason-LSPConfig
	m_lspconfig.setup({
		ensure_installed = { "lua_ls", "pyright", "pylsp", "clangd", "asm_lsp", "v_analyzer", "rust_analyzer" } -- Start with just one to test
	})

	-- Attach servers automatically
	vim.lsp.config('lua_ls', {})
	vim.lsp.enable('lua_ls')

	vim.lsp.config('pyright', {})
	vim.lsp.enable('pyright')

	vim.lsp.config('pylsp', {})
	vim.lsp.enable('pylsp')

	vim.lsp.config('clangd', {})
	vim.lsp.enable('clangd')

	vim.lsp.config('asm_lsp', {})
	vim.lsp.enable('asm_lsp')

	vim.lsp.config('rust_analyzer', {})
	vim.lsp.enable('rust_analyzer')

    vim.lsp.config('v_analyzer', {
        cmd = { "v-analyzer" },
        filetypes = { "v" },
        root_markers = { "v.mod", ".git" },
    })
    vim.lsp.enable('v_analyzer')


	local cmp = require'cmp'

    cmp.setup({
        mapping = cmp.mapping.preset.insert({
            ['<C-Space>'] = cmp.mapping(function()
                if cmp.visible() then
                    cmp.abort()      -- hide menu
                else
                    cmp.complete()   -- show menu
                end
            end, { 'i', 'c' }),

			['<Tab>'] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_next_item()
				else
					fallback()
				end
			end, { 'i', 's' }),

			['<S-Tab>'] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_prev_item()
				else
					fallback()
		 		end
			end, { 'i', 's' }),
		}),

		sources = {
			{ name = 'nvim_lsp' },
            { name = 'codeium' },
            { name = 'buffer' },
            { name = 'path' },

		},

        formatting = {
            fields = { 'abbr', 'icon', 'kind', 'menu' },
            format = require('lspkind').cmp_format({
                mode = 'symbol',
                maxwidth = {
                    menu = 50,
                    abbr = 50,
                },
                ellipsis_char = '...',
                show_labelDetails = true,
                symbol_map = { Codeium = "", },

                before = function (entry, vim_item)
                    -- ...
                    return vim_item
                end
            })
        }
    })

	vim.api.nvim_create_autocmd('LspAttach', {
		callback = function(args)
			local opts = {buffer = args.buf}

			vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
			vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
			vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
			vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
			vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
            vim.keymap.set('n', '<leader>vd', vim.diagnostic.open_float, opts)
            vim.keymap.set('n', '[d', vim.diagnostic.goto_next, opts)
            vim.keymap.set('n', ']d', vim.diagnostic.goto_prev, opts)
		end
	})
end

-- Run the setup function
setup_lsp()
