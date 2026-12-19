return {
    "lervag/vimtex",
    -- event = "VeryLazy",

    config = function()
        vim.g.vimtex_view_method = "skim"
        vim.g.vimtex_view_forward_search_on_start = 0
    end,
}
