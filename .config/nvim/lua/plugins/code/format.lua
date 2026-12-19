return {
    "stevearc/conform.nvim",
    event = "VeryLazy",

    keys = {
        {
            "<leader>fs",
            function()
                require("conform").format({ async = true })
            end,
        },
    },

    opts = {
        formatters_by_ft = {
            java = { "google-java-format" },
            c = { "clang_format" },
            cpp = { "clang_format" },
            sh = { "shfmt" },
            lua = { "stylua" },
            python = { "isort", "black" },
            tex = { "tex-fmt" },
            javascript = { "biome" },
            typescript = { "biome" },
            json = { "biome" },
            jsonc = { "biome" },
        },

        formatters = {
            clang_format = {
                append_args = {
                    "-style={IndentWidth: 4, ColumnLimit: 120, AccessModifierOffset: -4, IndentAccessModifiers: false}",
                },
            },
            stylua = {
                append_args = { "--indent-type", "Spaces", "--indent-width", "4" },
            },
            shfmt = {
                append_args = { "-i", "4" },
            },
            black = {
                append_args = { "--line-length=120" },
            },
            biome = {
                append_args = { "--javascript-formatter-line-width=120" },
            },
        },
    },
}
