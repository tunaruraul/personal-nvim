return {
    {
        'akinsho/bufferline.nvim',
        dependencies = 'nvim-tree/nvim-web-devicons',
        opts = {
            options = {
                themable = true,
                numbers = "ordinal",
                indicator = {
                    icon = '▎',
                    style = 'icon',
                },
                buffer_close_icon = '󰅖',
                modified_icon = '● ',
                close_icon = ' ',
                left_trunc_marker = ' ',
                right_trunc_marker = ' ',
            }
        }
    }
}
