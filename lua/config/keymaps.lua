local map = vim.keymap.set

map('n', '<leader>l', '<cmd>Lazy<cr>', { desc = 'Lazy' })

map('n', '<AS-h>', '<Cmd>BufferMovePrevious<CR>')
map('n', '<AS-l>', '<Cmd>BufferMoveNext<CR>')
map('n', '<A-1>', '<Cmd>BufferGoto 1<CR>')
map('n', '<A-2>', '<Cmd>BufferGoto 2<CR>')
map('n', '<A-3>', '<Cmd>BufferGoto 3<CR>')
map('n', '<A-4>', '<Cmd>BufferGoto 4<CR>')
map('n', '<A-5>', '<Cmd>BufferGoto 5<CR>')
map('n', '<A-6>', '<Cmd>BufferGoto 6<CR>')
map('n', '<A-7>', '<Cmd>BufferGoto 7<CR>')
map('n', '<A-8>', '<Cmd>BufferGoto 8<CR>')
map('n', '<A-9>', '<Cmd>BufferGoto 9<CR>')
map('n', '<A-0>', '<Cmd>BufferLast<CR>')
map('n', '<A-p>', '<Cmd>BufferPin<CR>')

map('n', '<leader>sf', ':Telescope file_browser<CR>', { desc = '[S]earch [F]iles'})
map('n', '<leader>sg', ':Telescope grep_string<CR>', { desc = '[S]earch [G]rep'})
map('n', '<leader>gs', ':Telescope git_status<CR>', { desc = '[G]it [S]tatus'})

map('n', '<leader>R', ':so %<CR>', { desc = 'Reload Nvim' })

map('n', '<leader>z', '<CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle Terminal' })
map('t', '<leader>z', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle Terminal' })
