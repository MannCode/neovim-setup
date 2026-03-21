# Neovim Setup (Lua + vim-plug)

A clean, modular, and modern **Neovim configuration** built with **Lua** and powered by **vim-plug**.

Designed for speed, productivity, and a smooth developer experience—with LSP, Treesitter, AI tools, and a custom startup dashboard.

---

##  Features

-  Fast and lightweight setup  
-  Modular Lua-based configuration  
-  Custom startup dashboard (Snacks.nvim)  
-  Fuzzy finding with Telescope  
-  File explorer (Neo-tree + NerdTree fallback)  
-  LSP support (Mason + lspconfig)  
-  Autocompletion (nvim-cmp)  
-  Modern UI (Rose Pine + Lualine)  
-  AI integration (Copilot + Windsurf)  
-  Navigation tools (Harpoon, Projects)  
-  Treesitter for syntax highlighting  
-  Smooth scrolling & animations  
-  Undo history visualization  

---

##  Dashboard (Snacks.nvim)

This setup includes a **custom-built dashboard using snacks.nvim**, providing a clean and minimal startup screen.

Features visible in the dashboard:
- Custom ASCII-style "FAILROOM" header
- Quick keymaps (Find File, New File, Recent Files, Config, Quit)
- Recent files list
- Projects list
- Project TODO tracking
- Git status overview
- Commit history
- Notifications panel
- Open issues tracker

This dashboard is designed to act as a complete developer hub right when Neovim starts.

Preview:

[Dashboard Screenshot]
./assets/dashboard.png

-----------------------------------------------------------

PLUGIN MANAGER

This setup uses vim-plug.

Install vim-plug:

curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

------------------------------------------------------------

PLUGINS OVERVIEW

Core:
- telescope.nvim
- plenary.nvim
- vim-which-key
- vim-be-good

UI / UX:
- rose-pine (colorscheme)
- lualine.nvim
- indent-blankline.nvim
- neoscroll.nvim
- windows.nvim
- snacks.nvim (dashboard)

File Management:
- neo-tree.nvim
- nerdtree

Git:
- vim-fugitive

Productivity:
- harpoon
- project.nvim
- undotree

LSP & Completion:
- nvim-lspconfig
- mason.nvim
- mason-lspconfig.nvim
- nvim-cmp
- cmp-nvim-lsp
- lspsaga.nvim

Syntax:
- nvim-treesitter

AI:
- github/copilot.vim
- windsurf.nvim

------------------------------------------------------------

INSTALLATION

1. Clone the repo:

git clone https://github.com/MannCode/neovim-setup ~/.config/nvim

2. Open Neovim:

nvim

3. Install plugins:

:PlugInstall

4. Restart Neovim

------------------------------------------------------------

LSP SETUP

Install LSP servers using:

:Mason

Example configuration:

vim.lsp.config('asm_lsp', {})
vim.lsp.enable('asm_lsp')

------------------------------------------------------------

TREESITTER

Update parsers:

:TSUpdate

------------------------------------------------------------

TERMINAL SETUP (macOS + Zsh)

This repo also includes a customized .zshrc:

- Custom colors and theme
- Enhanced terminal experience
- Automatically opens Neovim in fullscreen

Recommended terminal: iTerm2

------------------------------------------------------------

ADDING DASHBOARD SCREENSHOT

Create folder:

mkdir assets

Add image:
assets/dashboard.png

Commit:

git add assets/dashboard.png
git commit -m "Add dashboard preview"
git push

------------------------------------------------------------

FUTURE IMPROVEMENTS

- Migrate to lazy.nvim
- Add keybinding documentation
- Improve startup performance
- Add debugging (DAP) support
- Plugin lazy-loading

------------------------------------------------------------

CONTRIBUTING

Feel free to fork and customize this setup to match your workflow.

------------------------------------------------------------

SUPPORT

If you like this setup, consider giving it a star on GitHub!
- Fast load time  
- Quick shortcuts for workflow  
- Styled with Rose Pine theme  
- Designed for distraction-free start  

---
