local Plug = vim.fn['plug#']

vim.call('plug#begin')

    -- Standard plugins
    Plug 'preservim/nerdtree'
    Plug 'liuchengxu/vim-which-key'
    Plug 'nvim-telescope/telescope.nvim'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'rbgrouleff/bclose.vim'
    Plug 'ThePrimeagen/vim-be-good'
    Plug('rose-pine/neovim', { ['as'] = 'rose-pine' })
    Plug 'karb94/neoscroll.nvim'
    Plug 'nvimdev/lspsaga.nvim'
    Plug 'onsails/lspkind-nvim'
    Plug 'nvim-lualine/lualine.nvim'
    Plug 'ahmedkhalf/project.nvim'
    Plug 'lukas-reineke/indent-blankline.nvim'
    Plug 'folke/snacks.nvim'
    Plug 'tpope/vim-obsession'

    Plug 'anuvyklack/windows.nvim'
    Plug 'anuvyklack/middleclass'
    Plug 'anuvyklack/Animation.nvim'

    -- AI
    Plug 'github/copilot.vim'
    
    Plug 'Exafunction/windsurf.nvim'

    Plug 'nvim-lua/plenary.nvim' 
    Plug 'ThePrimeagen/harpoon'
    Plug 'mbbill/undotree'
    Plug 'tpope/vim-fugitive'

    -- Neo-Tree
    Plug('nvim-neo-tree/neo-tree.nvim', { ['branch'] = 'v3.x' })
    -- Dependencies
    Plug 'nvim-lua/plenary.nvim'
    Plug 'MunifTanjim/nui.nvim'
    Plug 'nvim-tree/nvim-web-devicons'

    -- Plugin with options (use a Lua table for the second argument)
    Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate' })

    -- for LSP
    Plug('neovim/nvim-lspconfig')             -- Essential: Collection of LSP configs
    Plug('williamboman/mason.nvim')           -- Tool: Easily install LSPs, linters, etc.
    Plug('williamboman/mason-lspconfig.nvim') -- Bridge: Connects mason with lspconfig

    -- Optional but highly recommended for autocompletion
    Plug('hrsh7th/nvim-cmp')     -- The completion engine
    Plug('hrsh7th/cmp-nvim-lsp') -- LSP source for nvim-cmp

vim.call('plug#end')

vim.cmd('silent! colorscheme rose-pine')
	
	vim.lsp.config('asm_lsp', {})
	vim.lsp.enable('asm_lsp')
vim.lsp.config('asm_lsp', {})
	vim.lsp.enable('asm_lsp')
