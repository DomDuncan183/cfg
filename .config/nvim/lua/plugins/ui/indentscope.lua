return {
    "echasnovski/mini.indentscope",
    event = "VeryLazy",

    opts = {
        symbol = "│",
        options = {
            try_as_border = true,
        },
    },

    init = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "lazy",
                "dashboard",
                "NvimTree",
                "oil_preview",
            },
            callback = function()
                vim.b.miniindentscope_disable = true
            end,
        })
    end,
}
