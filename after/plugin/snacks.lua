local Snacks = require("snacks")

-- =====================
-- Setup
-- =====================
Snacks.setup({
    bigfile = { enabled = false },
    dashboard = {
        enabled = true,
        width = 80,
        sections = {
            --{ section = "header" },
            {
                {
                    pane = 1,
                    {
                        section = "terminal",
                        cmd = "figlet -f ~/.config/ansi/ansi_shadow.flf 'PANICROOM' | lolcat -F 0.3 -t -p 100 -f",
                        height = 6,
                        padding = 1,
                        random = 10,
                        align = "center"
                    },
                    { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
                    { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                    { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                    {
                        section = "terminal",
                        -- This creates a dashed line. You can change "—" to "━" or "─"
                        cmd = [[echo -e "  \u001b[35m$(printf '%.s—' {1..104})\u001b[0m"]],
                        height = 1,
                        padding = 0,
                    },
                    {
                        section = "terminal",
                        title = "Project TODOs",
                        icon = "󰄬 ",
                        cmd = [[rg --vimgrep "TODO:|FIXME:|HACK:" | head -n 8 | jq -R -r 'split(":") as $p | ($p[0] | split("/") | .[-2:] | join("/")) as $path | "  \u001b[35m \u001b[0m \u001b[36m" + $path + "\u001b[0m " + ($p[3:] | join(": ") | sub("^\\s+"; ""))' | cut -c 1-98]],
                        height = 8,
                        padding = 1,
                        ttl = 0,
                        cache = false,
                    }
                },
                {
                    pane = 2,
                    {
                        section = "terminal",
                        cmd = "colorscript -e square",
                        height = 5,
                        padding = 1,
                    },
                    {
                        section = "terminal",
                        cmd = [[echo -e "\u001b[35m󱉭  Current Project: \u001b[0m\u001b[1m\u001b[36m$(basename $(git rev-parse --show-toplevel 2>/dev/null || pwd))\u001b[0m"]],
                        height = 1,
                        padding = { 1, 0 }, -- Adds a little space above the text
                        cache = false,
                    },
                    function()
                        local in_git = Snacks.git.get_root() ~= nil
                        local cmds = {
                            {
                                title = "oops",
                                cmd = "cowsay 'Not a git repo'",
                                icon = "¯\\_(ツ)_/¯",
                                height = 10,
                                cache = false,
                                ttl = 0,
                                enabled = not in_git,
                            },
                            {
                                title = "Notifications",
                                cmd = [[GH_FORCE_TTY=100% gh api "notifications?all=true" --jq '.[0:8] | .[] | (now - (.updated_at | fromdateiso8601)) as $d | (if $d < 3600 then "\(($d/60|floor))m" elif $d < 86400 then "\(($d/3600|floor))h" elif $d < 604800 then "\(($d/86400|floor))d" elif $d < 2592000 then "\(($d/604800|floor))w" else "\(($d/2592000|floor))mo" end) as $time | (if .unread then "\u001b[35m󰂚 \u001b[0m" else "   " end) + "\u001b[35m" + ($time + (" " * (3 - ($time|length)))) + "\u001b[0m \u001b[36m" + .repository.full_name + "\u001b[0m \u001b[35m→\u001b[0m " + .subject.title' | cut -c 1-104]],
                                icon = "󰂚",
                                height = 5,
                            },
                            {
                                icon = " ",
                                title = "Git Status",
                                cmd = [[s=$(git diff --stat=50 --stat-graph-width=15 -B -M -C --color=always); if [ -z "$s" ]; then echo -e "  \u001b[32m󰄬 \u001b[0m \u001b[35mUp to date\u001b[0m"; else echo "$s"; fi]],
                                height = 10,
                            },
                            {
                                title = "Commits History",
                                cmd = [[git log --graph --all --color=always -n 10 --format='@%at@%s' | jq -R -r 'if contains("@") then split("@") as $parts | $parts[0] as $graph | ($parts[1]|tonumber) as $t | $parts[2] as $s | (now - $t) as $diff | (if $diff < 3600 then "\(($diff/60|floor))m" elif $diff < 86400 then "\(($diff/3600|floor))h" elif $diff < 604800 then "\(($diff/86400|floor))d" elif $diff < 2592000 then "\(($diff/604800|floor))w" else "\(($diff/2592000|floor))mo" end) as $time | $graph + "\u001b[35m" + ($time + (" " * (5 - ($time|length)))) + "\u001b[0m " + $s else . end' | cut -c 1-78]],
                                icon = "⎇ ",
                                height = 10,
                            },
                            {
                                title = "Open Issues",
                                cmd = [[GH_FORCE_TTY=100% gh issue list -L 8 --json updatedAt,number,title --template '{{range .}}{{.updatedAt}}@{{.number}}@{{.title}}{{"\n"}}{{end}}' | jq -R -r 'split("@") as $parts | ($parts[0] | fromdateiso8601) as $t | $parts[1] as $n | $parts[2] as $s | (now - $t) as $d | (if $d < 3600 then "\(($d/60|floor))m" elif $d < 86400 then "\(($d/3600|floor))h" elif $d < 604800 then "\(($d/86400|floor))d" elif $d < 2592000 then "\(($d/604800|floor))w" else "\(($d/2592000|floor))mo" end) as $time | "\u001b[35m  " + ($time + (" " * (3 - ($time|length)))) + " #" + $n + "\u001b[0m " + $s' | cut -c 1-78]],
                                icon = " ",
                                height = 5,
                            },
                        }
                        return vim.tbl_map(function(cmd)
                            return vim.tbl_extend("force", {
                                pane = 2,
                                section = "terminal",
                                enabled = in_git,
                                padding = 1,
                                cache = false,
                                ttl = 0,
                                indent = 3,
                            }, cmd)
                        end, cmds)
                    end,
                },
            },
            { section = "startup" },
        },
    },
    explorer = { enabled = false },
    indent = { enabled = false },
    input = { enabled = false },

    notifier = {
        enabled = true,
        timeout = 3000,
    },

    picker = { enabled = true },
    quickfile = { enabled = false },
    scope = { enabled = false },
    scroll = { enabled = false },
    statuscolumn = { enabled = false },
    words = { enabled = false },

    styles = {
        notification = {},
    },
})

require("snacks").setup({
  terminal = {
    -- Ensure the terminal starts in insert (terminal) mode when opened
    start_insert = true,
    -- Automatically enter insert mode when switching to the terminal window
    auto_insert = true,
  },
})

-- =====================
-- Keymaps
-- =====================
local map = vim.keymap.set

-- Explorer

-- Pickers
map("n", "<leader><space>", function() Snacks.picker.smart() end)
map("n", "<leader>ff", function() Snacks.picker.files() end)
map("n", "<leader>fg", function() Snacks.picker.git_files() end)
map("n", "<leader>fr", function() Snacks.picker.recent() end)
map("n", "<leader>fb", function() Snacks.picker.buffers() end)

-- LSP navigation
map("n", "gd", function() Snacks.picker.lsp_definitions() end)
map("n", "gD", function() Snacks.picker.lsp_declarations() end)
map("n", "gr", function() Snacks.picker.lsp_references() end)
map("n", "gI", function() Snacks.picker.lsp_implementations() end)

-- Scratch buffer
map("n", "<leader>.", function() Snacks.scratch() end)

-- Terminal
map({ "n", "t" }, "<leader>/", function() Snacks.terminal() end)

-- Delete buffer
map("n", "<leader>bd", function() Snacks.bufdelete() end)

-- =====================
-- Debug helpers
-- =====================
_G.dd = function(...)
    Snacks.debug.inspect(...)
end

_G.bt = function()
    Snacks.debug.backtrace()
end

-- =====================
-- Toggles
-- =====================
Snacks.toggle.option("spell"):map("<leader>us")
Snacks.toggle.option("wrap"):map("<leader>uw")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.treesitter():map("<leader>uT")


-- =====================
-- Run File in terminal
-- =====================

vim.keymap.set("n", "<leader>r", function()

    local file = vim.fn.expand("%")
    local ext = vim.fn.expand("%:e")

    local runners = {
        c = "gcc % -o %:r && ./%:r",
        cpp = "g++ % -o %:r && ./%:r",
        rs = "rustc % && ./%:r",
        py = "python3 %",
        js = "node %",
        sh = "bash %",
        v = "v run %",
    }

    local cmd = nil

    if runners[ext] then
        cmd = runners[ext]
    elseif vim.fn.executable(file) == 1 then
        cmd = "./" .. file
    else
        print("file not executable")
        return
    end

    -- expand % filename expressions
    cmd = vim.fn.expandcmd(cmd)

    -- run in Snacks terminal
    local term = Snacks.terminal(nil, { auto_insert = true })
    local charn = vim.bo[term.buf].channel
    vim.defer_fn(function() 
        vim.fn.chansend(charn, { cmd })
    end, 100)

end, { desc = "Run current file" })

