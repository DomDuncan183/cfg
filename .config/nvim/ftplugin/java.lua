-- Match google-java-format and the default Google Checkstyle rules.
vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

local jdtls = require("jdtls")
local mason = vim.fn.stdpath("data") .. "/mason"
local command = mason .. "/bin/jdtls"
if vim.fn.executable(command) == 0 then
    vim.notify("Java tools are installing. Run :Mason to check, then reopen this file.", vim.log.levels.WARN)
    return
end

-- A hash keeps projects with the same directory name in separate workspaces.
local root = vim.fs.root(0, { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" })
    or vim.fs.root(0, { "pom.xml", "build.gradle", "build.gradle.kts" })
    or vim.fs.dirname(vim.api.nvim_buf_get_name(0))
local workspace = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.sha256(root):sub(1, 16)
local bundles = vim.fn.glob(
    mason .. "/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar",
    true,
    true
)
for _, jar in ipairs(vim.fn.glob(mason .. "/packages/java-test/extension/server/*.jar", true, true)) do
    local name = vim.fs.basename(jar)
    if name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" and name ~= "jacocoagent.jar" then
        table.insert(bundles, jar)
    end
end

jdtls.start_or_attach({
    cmd = { command, "-data", workspace },
    root_dir = root,
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    settings = {
        java = {
            signatureHelp = { enabled = true },
            contentProvider = { preferred = "fernflower" },
            configuration = { updateBuildConfiguration = "interactive" },
        },
    },
    init_options = { bundles = bundles },
    on_attach = function(_, bufnr)
        jdtls.setup_dap({ hotcodereplace = "auto" })
        local function map(key, fn, desc)
            vim.keymap.set("n", key, fn, { buffer = bufnr, desc = desc })
        end
        map("<leader>jo", jdtls.organize_imports, "Java: organize imports")
        map("<leader>df", jdtls.test_class, "Java: debug test class")
        map("<leader>dn", jdtls.test_nearest_method, "Java: debug nearest test")
        map("<leader>jc", function()
            jdtls.compile("full")
        end, "Java: compile project")
    end,
})
