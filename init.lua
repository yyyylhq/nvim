vim.loader.enable()

if vim.env.SSH_CONNECTION then
    vim.g.termfeatures = vim.tbl_extend(
        "force",
        vim.g.termfeatures or {},
        {
            osc52 = false,
        }
    )
end

require("configs.options")
require("configs.keymaps")
require("configs.lsp")
require("configs.treesitter")

require("plugins.mason")
require("plugins.lualine")
require("plugins.vim-lastplace")
require("plugins.which-key")
require("plugins.gitsigns")
require("plugins.noice")
require("plugins.snacks")
require("plugins.mini")
require("plugins.blink")
