return {
    "mfussenegger/nvim-lint",
    event = "VeryLazy",

    opts = {
        linters_by_ft = {
            java = { "checkstyle" },
            lua = { "luacheck" },
            tex = { "chktex" },
            sh = { "shellcheck" },
            javascript = { "biomejs" },
            typescript = { "biomejs" },
            json = { "biomejs" },
            jsonc = { "biomejs" },
        },

        linters = {
            pylint = {
                "-f",
                "json",
                "--from-stdin",
                "-d",
                "C0114,C0116",
                function()
                    return vim.api.nvim_buf_get_name(0)
                end,
            },

            luacheck = {
                "--formatter",
                "plain",
                "--codes",
                "--ranges",
                "--globals",
                "vim",
                "--",
                "-",
            },
        },
    },

    config = function(_, opts)
        local lint = require("lint")

        -- Checkstyle emits file:/ URIs; this nvim-lint parser expects file:///.
        local sarif = require("lint.parser").for_sarif({})
        lint.linters.checkstyle.parser = function(output, bufnr, cwd)
            output = output:gsub('("uri"%s*:%s*"file:)/([^/])', "%1///%2")
            return sarif(output, bufnr, cwd)
        end

        -- Prefer a project's Checkstyle rules; otherwise use bundled Google style.
        lint.linters.checkstyle.args = {
            "-f",
            "sarif",
            "-c",
            function()
                local config =
                    vim.fs.find({ "checkstyle.xml", ".checkstyle.xml", "config/checkstyle/checkstyle.xml" }, {
                        upward = true,
                        path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)),
                        type = "file",
                    })[1]
                return config or "/google_checks.xml"
            end,
        }

        lint.linters_by_ft = opts.linters_by_ft
        for program, options in pairs(opts.linters) do
            lint.linters[program].args = options
        end

        vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
            group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
            callback = function()
                require("lint").try_lint()
            end,
        })
    end,
}
