vim.api.nvim_create_augroup("VimTex", { clear = true })
vim.api.nvim_create_autocmd("User", {
    desc = "Cleanup on exit",
    pattern = "VimtexEventQuit",
    group = "VimTex",
    command = "VimtexClean",
})

vim.api.nvim_create_autocmd("CmdlineLeave", {
    group = vim.api.nvim_create_augroup("cmdline", { clear = true }),
    callback = function()
        vim.fn.timer_start(5000, function()
            vim.cmd("echon ' '")
        end)
    end,
})
