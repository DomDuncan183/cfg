return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "mason-org/mason.nvim",
        { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
        { "theHamsta/nvim-dap-virtual-text", opts = {} },
    },
    keys = {
        {
            "<leader>db",
            function()
                require("dap").toggle_breakpoint()
            end,
            desc = "Debug: toggle breakpoint",
        },
        {
            "<leader>dB",
            function()
                require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end,
            desc = "Debug: conditional breakpoint",
        },
        {
            "<leader>dc",
            function()
                require("dap").continue()
            end,
            desc = "Debug: start / continue",
        },
        {
            "<leader>dC",
            function()
                require("dap").run_to_cursor()
            end,
            desc = "Debug: run to cursor",
        },
        {
            "<leader>di",
            function()
                require("dap").step_into()
            end,
            desc = "Debug: step into",
        },
        {
            "<leader>dO",
            function()
                require("dap").step_over()
            end,
            desc = "Debug: step over",
        },
        {
            "<leader>do",
            function()
                require("dap").step_out()
            end,
            desc = "Debug: step out",
        },
        {
            "<leader>dl",
            function()
                require("dap").run_last()
            end,
            desc = "Debug: run last",
        },
        {
            "<leader>dt",
            function()
                require("dap").terminate()
            end,
            desc = "Debug: terminate",
        },
        {
            "<leader>dr",
            function()
                require("dap").repl.toggle()
            end,
            desc = "Debug: toggle REPL",
        },
        {
            "<leader>du",
            function()
                require("dapui").toggle()
            end,
            desc = "Debug: toggle UI",
        },
        {
            "<leader>de",
            function()
                require("dapui").eval()
            end,
            mode = { "n", "v" },
            desc = "Debug: evaluate expression",
        },
    },
    config = function()
        local dap, dapui = require("dap"), require("dapui")
        dapui.setup()

        dap.listeners.after.event_initialized.dapui_config = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated.dapui_config = function()
            dapui.close()
        end
        dap.listeners.before.event_exited.dapui_config = function()
            dapui.close()
        end

        -- Mason exposes the adapter here, independent of the shell's PATH.
        dap.adapters.codelldb = {
            type = "server",
            port = "${port}",
            executable = {
                command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
                args = { "--port", "${port}" },
            },
        }

        for _, filetype in ipairs({ "c", "cpp" }) do
            dap.configurations[filetype] = {
                {
                    name = "Launch executable (CodeLLDB)",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        local path = vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                        if path == "" then
                            return dap.ABORT
                        end
                        return vim.fn.fnamemodify(path, ":p")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                    args = {},
                },
            }
        end
    end,
}
