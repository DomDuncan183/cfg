local map = vim.keymap.set

map("n", "[b", vim.cmd.bprev)
map("n", "]b", vim.cmd.bnext)

map("n", "<leader>tt", function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { noremap = true, silent = true, desc = "toggle vim diagnostics" })

vim.keymap.set("n", "i", function()
    return vim.api.nvim_get_current_line():match("^%s*$") and '"_cc' or "i"
end, { expr = true, desc = "Insert with indentation on blank lines" })

map("i", "<M-;>", "<C-c>A;")
map("n", "<M-;>", "A;<C-c>")

map("n", "Q", "<nop>")
map("n", "<F1>", "<nop>")
map("n", "q:", "<nop>")
map("n", "<C-z>", "<nop>")

map("n", "-", vim.cmd.Oil)
map("n", "<leader>lz", vim.cmd.Lazy)
map("n", "<leader>bd", "<cmd>bdelete<cr>")

-- clear highlights
map("n", "<leader>hl", vim.cmd.noh)

-- window splits
map("n", "<leader>sv", "<C-w>v<C-w>l")
map("n", "<leader>sh", "<C-w>s<C-w>j")
map("n", "<leader>sk", "<cmd>q<cr>")
map("n", "<leader>ve", "<C-w>=")
map("n", "<leader>vv", "<C-w>_")
map("n", "<leader>vh", "<C-w>|")

-- move between windows
map("n", "<M-h>", "<C-w>h")
map("n", "<M-j>", "<C-w>j")
map("n", "<M-k>", "<C-w>k")
map("n", "<M-l>", "<C-w>l")
map("t", "<M-h>", "<C-\\><C-N><C-w>h")
map("t", "<M-j>", "<C-\\><C-N><C-w>j")
map("t", "<M-k>", "<C-\\><C-N><C-w>k")
map("t", "<M-l>", "<C-\\><C-N><C-w>l")

-- puts cursor back
map("n", "J", "mzJ`z")

-- keeps cursor center when
-- jumping pages
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "<C-f>", "<C-f>zz")
map("n", "<C-b>", "<C-b>zz")

-- keeps cursor center when
-- jumping to next search
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- deletes the highlight
-- into the void register
map("x", "<leader>p", '"_dP')

-- system clipboard
map({ "n", "v" }, "<leader>y", '"+y')
map({ "n", "v" }, "<leader>d", '"_d')

-- starts search and replace on the current hovered word
map("n", "<leader>ss", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")

-- makes shell script executable
map("n", "<leader>x", "<cmd>!chmod +x %<cr>", { silent = true })
