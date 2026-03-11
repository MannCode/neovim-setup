local Plug = vim.fn['plug#']

vim.call('plug#begin')

  -- Standard plugins
  Plug 'preservim/nerdtree'
  Plug 'francoiscabrol/ranger.vim'
  Plug 'liuchengxu/vim-which-key'
  Plug 'nvim-telescope/telescope.nvim'
  Plug 'nvim-lua/plenary.nvim'
  Plug 'rbgrouleff/bclose.vim'
  Plug 'ThePrimeagen/vim-be-good'
  Plug('rose-pine/neovim', { ['as'] = 'rose-pine' })

  Plug 'nvim-lua/plenary.nvim' 
  Plug 'ThePrimeagen/harpoon'
  Plug 'mbbill/undotree'
  Plug 'tpope/vim-fugitive'
  
  -- Plugin with options (use a Lua table for the second argument)
  Plug('nvim-treesitter/nvim-treesitter', { ['do'] = ':TSUpdate' })

vim.call('plug#end')

vim.cmd('silent! colorscheme rose-pine')
