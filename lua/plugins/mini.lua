vim.pack.add(
    {
        {
            src = "https://github.com/nvim-mini/mini.nvim",
        },
    },
    {
        confirm = true,
        load = true,
    }
)

require("mini.pairs").setup({
    modes = {
        insert = true,
        command = true,
        terminal = false,
    },
})
