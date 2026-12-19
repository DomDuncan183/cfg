return {
    { "nvim-mini/mini.ai", version = false, event = "VeryLazy", opts = {} },
    { "nvim-mini/mini.align", version = false, event = "VeryLazy", opts = {} },
    { "nvim-mini/mini.comment", version = false, event = "VeryLazy", opts = {} },
    {
        "nvim-mini/mini.move",
        version = false,
        event = "VeryLazy",
        opts = {
            mappings = {
                left = "<M-h>",
                right = "<M-l>",
                down = "<M-j>",
                up = "<M-k>",
                line_left = "",
                line_right = "",
                line_down = "",
                line_up = "",
            },
        },
    },
    { "nvim-mini/mini.pairs", version = false, event = "VeryLazy", opts = {} },
    { "nvim-mini/mini.splitjoin", version = false, event = "VeryLazy", opts = {} },
    { "nvim-mini/mini.surround", version = false, event = "VeryLazy", opts = {} },
}
