vim.pack.add(
    {
        {
            src = "https://github.com/saghen/blink.lib",
        },
        {
            src = "https://github.com/saghen/blink.cmp",
            name = "blink"
        }
    },
    {
        confirm = true,
        load = true
    }
)

require("blink.cmp").build():pwait()

require("blink.cmp").setup({
    keymap = {
        preset = "default",

        ["<C-space>"] = false,
        ["<C-h>"] = { "show", "show_documentation", "hide_documentation" },

        -- "scroll_documentation_down",
        -- ["<C-b>"] = {
        --     function(cmp)
        --         if cmp.is_documentation_visible() then
        --             cmp.scroll_documentation_down()
        --         elseif cmp.is_signature_visible() then
        --             cmp.scroll_signature_down()
        --         end
        --
        --         return true
        --     end,
        -- },
        -- ["<C-f>"] = {
        --     function(cmp)
        --         if cmp.is_documentation_visible() then
        --             cmp.scroll_documentation_up()
        --         elseif cmp.is_signature_visible() then
        --             cmp.scroll_signature_up()
        --         end
        --
        --         return true
        --     end,
        -- },
            -- "scroll_signature_down", "fallback" },
        -- ["<C-f>"] = { "scroll_documentation_up", "scroll_signature_up", "fallback" },
    },

    completion = {
        menu = {
            auto_show = true,
            border = "rounded",
        },

        documentation = {
            enabled = true,

            auto_show = true,
            auto_show_delay_ms = 200,

            treesitter_highlighting = false,

            window = {
                border = "rounded",
            },
        },

        list = {
            selection = {
                preselect = false,
                auto_insert = true,
            },
        },
    },

    signature = {
        enabled = true,

        window = {
            border = "rounded",
            show_documentation = true,
        },
    },

    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
    },

    fuzzy = {
        implementation = "prefer_rust",
    },
})
