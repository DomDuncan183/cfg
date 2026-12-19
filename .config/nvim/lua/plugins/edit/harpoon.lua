local keys = {
    {
        "<leader>ho",
        function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Show Harpoon menu",
    },
    {
        "<leader>ha",
        function()
            require("harpoon"):list():add()
        end,
        desc = "Add file to Harpoon",
    },
}

for index = 1, 10 do
    keys[#keys + 1] = {
        "<M-" .. (index % 10) .. ">",
        function()
            require("harpoon"):list():select(index)
        end,
        desc = "Go to Harpoon file " .. index,
    }
end

return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = keys,
    config = function()
        require("harpoon"):setup()
    end,
}
