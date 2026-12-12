vim.pack.add(
    {
        {
            src = "https://github.com/folke/snacks.nvim",
            name = "snacks"
        }
    },
    {
        confirm = true,
        load = true
    }
)

require("snacks").setup({
    picker = {
        enabled = true,

        ui_select = true,

        formatters = {
            file = {
                filename_first = true,
            },
        },

        jump = {
            reuse_win = true,
        },

        win = {
            input = {
                keys = {
                    ["<Esc>"] = {
                        "close",
                        mode = { "n", "i" },
                    },
                },
            },
        },

        sources = {
            explorer = {
                auto_close = false,
                follow_file = true,

                hidden = true,
                ignored = false,

                git_status = true,
                git_status_open = false,
                git_untracked = true,

                diagnostics = true,
                diagnostics_open = false,

                watch = true,

                layout = {
                    preset = "sidebar",
                    preview = false,

                    layout = {
                        position = "left",
                        width = 35,
                    },
                },
            },
        },
    },

    explorer = {
        enabled = true,
        replace_netrw = true,
        trash = true,
    },

    notifier = {
        enabled = false,
    },

    animate = {
        duration = 20, -- ms per step
        easing = "linear",
        fps = 60,
    },

    indent = {
        indent = {
            enabled = true, -- enable indent guides

            priority = 1,

            char = "│",

            only_scope = false, -- only show indent guides of the scope
            only_current = false, -- only show indent guides in the current window

            hl = "SnacksIndent",
        },

        animate = {
            enabled = true,

            style = "up_down",

            easing = "linear",

            duration = {
                step = 20, -- ms per step
                total = 500, -- maximum duration
            },
        },

        scope = {
            enabled = true,
            priority = 200,

            char = "│",
            underline = true,

            only_current = false,
            hl = "SnacksIndentScope",
        },

        chunk = {
            enabled = false,

            only_current = false,
            priority = 200,
            hl = "SnacksIndentChunk",
            char = {
                -- corner_top = "┌",
                -- corner_bottom = "└",
                corner_top = "╭",
                corner_bottom = "╰",
                horizontal = "─",
                vertical = "│",
                arrow = ">",
            },
        },
    },
})

vim.keymap.set(
    { "n" },
    "<leader>ff",
    function()
        Snacks.picker.files()
    end,
    { desc = "Find Files" }
)

vim.keymap.set(
    { "n" },
    "<leader>fb",
    function() Snacks.picker.buffers() end,
    { desc = "Find Buffers" }
)

vim.keymap.set(
    { "n" },
    "<leader>fr",
    function() Snacks.picker.recent() end,
    { desc = "Recent Files" }
)

vim.keymap.set(
    { "n" },
    "<leader>fc",
    function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end,
    { desc = "Find Config Files" }
)

vim.keymap.set(
    { "n" },
    "<leader>sp",
    function() Snacks.picker() end,
    { desc = "Search Pickers" }
)

vim.keymap.set(
    { "n" },
    "<leader>sh",
    function() Snacks.picker.help() end,
    { desc = "Search Help" }
)

vim.keymap.set(
    { "n" },
    "<leader>sk",
    function() Snacks.picker.keymaps() end,
    { desc = "Search Keymaps" }
)

vim.keymap.set(
    { "n" },
    "<leader>sd",
    function() Snacks.picker.diagnostics() end,
    { desc = "Search Diagnostics" }
)

vim.keymap.set(
    { "n" },
    "<leader>sb",
    function() Snacks.picker.lines() end,
    { desc = "Search Buffer Lines" }
)

vim.keymap.set(
    { "n" },
    "<leader>sw",
    function() Snacks.picker.grep_word() end,
    { desc = "Search Word" }
)

vim.keymap.set(
    { "n" },
    "<leader>sr",
    function() Snacks.picker.resume() end,
    { desc = "Resume Picker" }
)

vim.keymap.set(
    { "n" },
    "<leader>sp",
    function() Snacks.picker() end,
    { desc = "Search Pickers" }
)

vim.keymap.set(
    { "n" },
    "<leader>gs",
    function() Snacks.picker.git_status() end,
    { desc = "Git Status" }
)

vim.keymap.set(
    { "n" },
    "<leader>gl",
    function() Snacks.picker.git_log() end,
    { desc = "Git Log" }
)

vim.keymap.set(
    { "n" },
    "<leader>gb",
    function() Snacks.picker.git_branches() end,
    { desc = "Git Branches" }
)

vim.keymap.set(
    { "n" },
    "<leader>ex", function() Snacks.explorer() end,
    { desc = "File Explorer" }
)

vim.keymap.set(
    { "n" },
    "<leader>EX", function() Snacks.explorer.reveal() end,
    { desc = "Reveal Current File" }
)
