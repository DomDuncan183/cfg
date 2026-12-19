return {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    keys = {
        {
            "<leader>tc",
            function()
                local command = require("copilot.command")
                if require("copilot.client").is_disabled() then
                    command.enable()
                    vim.notify("Copilot enabled")
                else
                    command.disable()
                    vim.notify("Copilot disabled")
                end
            end,
            desc = "Toggle Copilot",
        },
    },

    opts = {
        panel = { enabled = false },
        suggestion = {
            enabled = true,
            auto_trigger = true,
            keymap = {
                accept = "<M-l>",
                accept_line = "<M-j>",
                next = "<M-]>",
                prev = "<M-[>",
                dismiss = "<C-]>",
            },
        },
    },

    config = function(_, opts)
        require("copilot").setup(opts)
        require("copilot.command").disable()

        local group = vim.api.nvim_create_augroup("CopilotBlink", { clear = true })
        vim.api.nvim_create_autocmd("User", {
            group = group,
            pattern = { "BlinkCmpMenuOpen", "BlinkCmpMenuClose" },
            callback = function(event)
                vim.b.copilot_suggestion_hidden = event.match == "BlinkCmpMenuOpen"
            end,
        })
    end,
}
