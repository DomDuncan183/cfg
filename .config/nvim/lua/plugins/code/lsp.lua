return {
    {
        "neovim/nvim-lspconfig",
        dependencies = { "saghen/blink.cmp" },
        config = function()
            vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = {
                                "vim",
                            },
                        },
                    },
                },
            })

            vim.lsp.config("texlab", {
                settings = {
                    texlab = {
                        chktex = {
                            onOpenAndSave = true,
                            onEdit = true,
                        },
                    },
                },
            })
        end,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
        opts = {
            -- nvim-jdtls owns startup so debug/test bundles are loaded exactly once.
            automatic_enable = { exclude = { "jdtls" } },
            ensure_installed = {
                "jdtls",
                "clangd",
                "bashls",
                "lua_ls",
                "texlab",
                "pyright",
                "vtsls",
            },
        },
    },
}
