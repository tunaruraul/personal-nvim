return {
    {
        'numToStr/FTerm.nvim',
        config = function()
            require("FTerm").setup({
                dimensions = {
                    height = 0.7,
                    width = 0.7,
                },
            })
        end,
    }
}
