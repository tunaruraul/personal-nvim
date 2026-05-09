return {
    { "shaunsingh/nord.nvim",
        priority = 1000, -- important
        config = function()
            vim.cmd.colorscheme("nord")
        end,
    },
}
