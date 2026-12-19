return {
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
        dependencies = { "rafamadriz/friendly-snippets" },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
        end,

        -- keys = {
        --     {
        --         "<M-p>",
        --         function()
        --             require("luasnip").jump(-1)
        --         end,
        --         mode = { "i", "s", "v", "x" },
        --     },
        --     {
        --         "<M-n>",
        --         function()
        --             require("luasnip").jump(1)
        --         end,
        --         mode = { "i", "s", "v", "x" },
        --     },
        -- },
    },
    {
        "saghen/blink.cmp",
        dependencies = { "L3MON4D3/LuaSnip" },
        version = "1.*",
        event = { "InsertEnter", "CmdlineEnter" },

        opts = {
            keymap = { preset = "default" },
            appearance = {
                nerd_font_variant = "mono",
            },

            -- completion = { documentation = { auto_show = false } },
            completion = {
                documentation = { auto_show = false },
                ghost_text = { enabled = true },
                list = {
                    selection = { preselect = true, auto_insert = false },
                },
            },

            snippets = { preset = "luasnip" },
            sources = {
                default = { "lsp", "path", "snippets", "buffer" },
                providers = {
                    snippets = {
                        score_offset = 4,
                    },
                    lsp = {
                        score_offset = 3,
                    },
                    path = {
                        score_offset = 2,
                    },
                    buffer = {
                        score_offset = 1,
                    },
                },
            },
            fuzzy = { implementation = "prefer_rust_with_warning" },
        },

        opts_extend = { "sources.default" },
    },
}
