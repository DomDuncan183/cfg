return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local treesitter = require("nvim-treesitter")
        treesitter.setup()
        treesitter.install({
            "csv",
            "json",
            "fish",
            "ini",
            "toml",
            "dockerfile",
            "python",
            "bash",
            "c",
            "cpp",
            "java",
            "lua",
            "vim",
            "vimdoc",
            "query",
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
            callback = function(event)
                -- Some filetypes have no installed parser.
                pcall(vim.treesitter.start, event.buf)
            end,
        })
    end,
}
