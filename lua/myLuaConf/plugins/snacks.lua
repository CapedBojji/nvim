local opts = {
    picker = {
        enabled = true,
    }
}

local keys = {
    { "<leader><space>", function() Snacks.picker.files() end, desc = "Find Files" },
}

return {
    {
        "snacks.nvim",
        priority = 1000,
        lazy = false,
        for_cat = "general.snacks",
        keys = keys,
        after = function(plugin)
            require("snacks").setup(opts)
        end,
    }
}