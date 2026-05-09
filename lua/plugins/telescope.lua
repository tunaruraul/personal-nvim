return {
  {
    "nvim-telescope/telescope-file-browser.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local telescope = require("telescope")
      local fb_actions = require("telescope._extensions.file_browser.actions")

      telescope.setup({
        extensions = {
          file_browser = {
            hijack_netrw = true,
            hidden = true,
            mappings = {
              ["n"] = {
                ["N"] = fb_actions.create,
                ["h"] = fb_actions.goto_parent_dir,
                ["/"] = function()
                  vim.cmd("startinsert")
                end,
              },
            },
          },
        },
      })

      telescope.load_extension("file_browser")
    end,
  },
}
