return {
    {
        "mfussenegger/nvim-jdtls",
        ft = "java",
        dependencies = {
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
            "mfussenegger/nvim-dap",
            "mason-org/mason.nvim",
        },
        init = function()
            -- Homebrew JDKs need no system-wide symlink for Neovim tools.
            if not vim.env.JAVA_HOME or vim.env.JAVA_HOME == "" then
                for _, home in ipairs({
                    "/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home",
                    "/usr/local/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home",
                }) do
                    if vim.fn.executable(home .. "/bin/java") == 1 then
                        vim.env.JAVA_HOME = home
                        vim.env.PATH = home .. "/bin:" .. vim.env.PATH
                        break
                    end
                end
            end
        end,
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = { "java-debug-adapter", "java-test", "google-java-format", "checkstyle" },
            integrations = { ["mason-lspconfig"] = false, ["mason-null-ls"] = false, ["mason-nvim-dap"] = false },
        },
    },
}
