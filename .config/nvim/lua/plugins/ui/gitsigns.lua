return {
    "lewis6991/gitsigns.nvim",
    event = "VeryLazy",

    config = function()
        require("gitsigns").setup({
            signs = {
                add = { text = "+" },
            },
        })
    end,
}
