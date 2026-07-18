-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local opts = { noremap = true, silent = true }

-- use ; to enter command mode
vim.keymap.set({ 'n', 'x' }, ';', ':', { noremap = true })

-- save file
vim.keymap.set('n', '<C-s>', '<cmd> w <CR>', opts)

-- save file without auto-formatting
vim.keymap.set('n', '<leader>sn', '<cmd>noautocmd w <CR>', opts)

-- delete single character without copying into register
vim.keymap.set('n', 'x', '"_x', opts)

-- Buffers
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>x', ':bdelete!<CR>', opts) -- close buffer
vim.keymap.set('n', '<leader>b', '<cmd> enew <CR>', opts) -- new buffer

-- Window management
vim.keymap.set('n', '<leader>v', '<C-w>v', opts) -- split window vertically
vim.keymap.set('n', '<leader>h', '<C-w>s', opts) -- split window horizontally
vim.keymap.set('n', '<leader>se', '<C-w>=', opts) -- make split windows equal width & height
-- vim.keymap.set('n', '<leader>xs', ':close<CR>', opts) -- close current split window
vim.keymap.set('n', '<leader>vt', '<cmd>botright vsplit | terminal<CR>', opts) -- open terminal in vertical split on the right
vim.keymap.set('t', '<C-x>', '<C-\\><C-n>', opts) -- exit terminal insert mode

-- Navigate between splits
vim.keymap.set('n', '<C-k>', ':wincmd k<CR>', opts)
vim.keymap.set('n', '<C-j>', ':wincmd j<CR>', opts)
vim.keymap.set('n', '<C-h>', ':wincmd h<CR>', opts)
vim.keymap.set('n', '<C-l>', ':wincmd l<CR>', opts)

-- Toggle line wrapping
vim.keymap.set('n', '<leader>lw', '<cmd>set wrap!<CR>', opts)

-- Keep last yanked when pasting
vim.keymap.set('v', 'p', '"_dP', opts)

-- File explorer ------------------------------------------------------------
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeOpen<cr>', { desc = 'Open file explorer' })

-- Lazygit (floating, via snacks) -------------------------------------------
vim.keymap.set('n', '<leader>gg', function() require('snacks').lazygit() end, { desc = 'Lazygit' })

-- Telescope ----------------------------------------------------------------
vim.keymap.set('n', '<leader>ff', function() require('telescope.builtin').find_files() end,  { desc = 'Telescope: Find files' })
vim.keymap.set('n', '<leader>fg', function() require('telescope.builtin').live_grep() end,   { desc = 'Telescope: Live grep' })
vim.keymap.set('n', '<leader>fb', function() require('telescope.builtin').buffers() end,     { desc = 'Telescope: Buffers' })
vim.keymap.set('n', '<leader>fo', function() require('telescope.builtin').oldfiles() end,    { desc = 'Telescope: Recent files' })
vim.keymap.set('n', '<leader>fw', function() require('telescope.builtin').grep_string() end, { desc = 'Telescope: Word under cursor' })
vim.keymap.set('n', '<leader>fh', function() require('telescope.builtin').help_tags() end,   { desc = 'Telescope: Help tags' })
vim.keymap.set('n', '<leader>fd', function() require('telescope.builtin').diagnostics() end, { desc = 'Telescope: Diagnostics' })
vim.keymap.set('n', '<leader>fr', function() require('telescope.builtin').resume() end,      { desc = 'Telescope: Resume last' })

-- Comment ------------------------------------------------------------------
vim.keymap.set('n', '<leader>/', '<Plug>(comment_toggle_linewise_current)', { desc = 'Toggle comment line' })
vim.keymap.set('x', '<leader>/', '<Plug>(comment_toggle_linewise_visual)',  { desc = 'Toggle comment selection' })

-- LSP (bound per-buffer when a language server attaches) --------------------
vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP keymaps',
    callback = function(ev)
        local function lspopts(desc)
            return { buffer = ev.buf, desc = 'LSP: ' .. desc }
        end

        vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition,     lspopts('Go to definition'))
        vim.keymap.set('n', '<leader>gD', vim.lsp.buf.declaration,    lspopts('Go to declaration'))
        vim.keymap.set('n', '<leader>gi', vim.lsp.buf.implementation, lspopts('Go to implementation'))
        vim.keymap.set('n', '<leader>gr', vim.lsp.buf.references,     lspopts('References'))
        vim.keymap.set('n', 'K',          vim.lsp.buf.hover,          lspopts('Hover docs'))
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename,        lspopts('Rename symbol'))
        vim.keymap.set({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, lspopts('Code action'))
        vim.keymap.set('n', '[d',         vim.diagnostic.goto_prev,   lspopts('Prev diagnostic'))
        vim.keymap.set('n', ']d',         vim.diagnostic.goto_next,   lspopts('Next diagnostic'))
        vim.keymap.set('n', '<leader>ce', vim.diagnostic.open_float,  lspopts('Show diagnostic'))
    end,
})

-- Format
vim.keymap.set('n', '<leader>fm', function() require('conform').format({ async = false, lsp_format = 'fallback' }) end, { desc = 'Format buffer' })
-- Format and save
vim.keymap.set('n', '<leader>fmw', function() require('conform').format({ async = false, lsp_format = 'fallback' }); vim.cmd('write') end, { desc = 'Format and save' })

-- Trouble
vim.keymap.set('n', '<leader>tx', '<cmd>Trouble diagnostics toggle<cr>',              { desc = 'Trouble: Diagnostics' })
vim.keymap.set('n', '<leader>tX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = 'Trouble: Buffer diagnostics' })
vim.keymap.set('n', '<leader>tl', '<cmd>Trouble loclist toggle<cr>',                  { desc = 'Trouble: Location list' })
vim.keymap.set('n', '<leader>tq', '<cmd>Trouble qflist toggle<cr>',                   { desc = 'Trouble: Quickfix list' })
vim.keymap.set('n', '<leader>dd', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>',   { desc = 'Trouble: LSP defs/refs (sidebar)' })
vim.keymap.set('n', '<leader>ds', '<cmd>Trouble symbols toggle focus=false win.position=right<cr>', { desc = 'Trouble: Document symbols (outline)' })

-- Buffer resizes
vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>',  '<cmd>vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Up>',    '<cmd>resize +2<CR>', opts)
vim.keymap.set('n', '<C-Down>',  '<cmd>resize -2<CR>', opts)
