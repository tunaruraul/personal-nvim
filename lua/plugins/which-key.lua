return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "modern",
        keys = {
            scroll_down = "<c-d>", -- binding to scroll down inside the popup
            scroll_up = "<c-u>", -- binding to scroll up inside the popup
        },
    },
  }
}
