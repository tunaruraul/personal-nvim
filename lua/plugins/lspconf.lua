return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "clangd",
        "verible",
        "jdtls",
      },
      automatic_enable = {
        "clangd",
        "verible",
        "jdtls",
      },
    },
  },

  {
      "neovim/nvim-lspconfig",
      dependencies = {
        "hrsh7th/cmp-nvim-lsp",
      },
      config = function()
          vim.diagnostic.config({
              virtual_text = false,
          })

          vim.o.updatetime = 250

          vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              callback = function()
                  vim.diagnostic.open_float(nil, {
                      focus = false,
                  })
              end,
          })

          vim.filetype.add({
              extension = {
                  v = "verilog",
                  sv = "systemverilog",
              },
          })

          local capabilities = require("cmp_nvim_lsp").default_capabilities()

          vim.lsp.config("clangd", {
              capabilities = capabilities,
          })

          vim.lsp.config("verible", {
              capabilities = capabilities,
              filetypes = { "verilog", "systemverilog" },
          })

          vim.lsp.config("jdtls", {
              capabilities = capabilities,
          })

          vim.api.nvim_create_autocmd("LspAttach", {
              callback = function(event)
                  local opts = function(desc)
                      return {
                          buffer = event.buf,
                          desc = "LSP: " .. desc,
                          silent = true,
                      }
                  end

                  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
                  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
                  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Go to implementation"))
                  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts("References"))
                  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Hover documentation"))

                  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename"))
                  vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts("Code action"))
                  vim.keymap.set("n", "<leader>f", function()
                      vim.lsp.buf.format({ async = true })
                  end, opts("Format"))
              end,
          })
      end,
  },

  {
      "hrsh7th/nvim-cmp",
      dependencies = {
          "hrsh7th/cmp-nvim-lsp",
          "hrsh7th/cmp-buffer",
          "hrsh7th/cmp-path",
          "L3MON4D3/LuaSnip",
          "saadparwaiz1/cmp_luasnip",
      },
      config = function()
          local cmp = require("cmp")

          cmp.setup({
              snippet = {
                  expand = function(args)
                      require("luasnip").lsp_expand(args.body)
                  end,
              },

              mapping = cmp.mapping.preset.insert({
                  ["<C-Space>"] = cmp.mapping.complete(),
                  ["<CR>"] = cmp.mapping.confirm({ select = true }),
                  ["<Tab>"] = cmp.mapping.select_next_item(),
                  ["<S-Tab>"] = cmp.mapping.select_prev_item(),
              }),

              sources = cmp.config.sources({
                  { name = "nvim_lsp" },
                  { name = "luasnip" },
                  { name = "path" },
                  { name = "buffer" },
              }),
          })
      end,
  }
}
