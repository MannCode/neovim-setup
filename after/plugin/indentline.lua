require("ibl").setup({
    vim.api.nvim_set_hl(0, "IblScope", { fg = "#4c566a" }),

    indent = {
        -- Use "│" (U+2502) instead of "|"
        char = "│", 
    },

    scope = {
        show_start = false,
        show_end = false,
    },
})
