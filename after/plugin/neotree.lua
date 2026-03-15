require("neo-tree").setup({

  close_if_last_window = true,

  popup_border_style = "rounded",

  enable_git_status = true,
  enable_diagnostics = true,

  filesystem = {
    filtered_items = {
      hide_dotfiles = true,
      hide_gitignored = true,
      hide_by_name = {
        "node_modules",
        ".git"
      },
    },

    follow_current_file = {
      enabled = true,
    },

    use_libuv_file_watcher = true,
  },


  default_component_configs = {

    indent = {
      indent_size = 2,
      padding = 1,
      with_markers = true,
    },

    git_status = {
      symbols = {
        added     = "✚",
        modified  = "",
        deleted   = "✖",
        renamed   = "󰁕",
        untracked = "★",
        ignored   = "◌",
        unstaged  = "✗",
        staged    = "✓",
        conflict  = "",
      },
    },
  },
})

vim.keymap.set("n", "<leader>e", "<Cmd>Neotree filesystem reveal left toggle<CR>")
