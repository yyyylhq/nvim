vim.api.nvim_create_autocmd(
    "FileType",
    {
        group = vim.api.nvim_create_augroup(
            "treesitter_highlight",
            {
                clear = true,
            }
        ),

        pattern = {
            "c", "python", "lua",
        },

        callback = function(ev)
            local lang = vim.treesitter.language.get_lang(ev.match)

            if lang and vim.treesitter.language.add(lang) then
                vim.treesitter.start(ev.buf, lang)
            end
        end,
    }
)
