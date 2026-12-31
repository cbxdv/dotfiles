local map = vim.keymap.set

-- use ; to enter command mode
map({ 'n', 'x' }, ';', ':', { noremap = true })

-- snacks - explorer
-- map('n', '<leader>e', function ()
--     local explorer = Snacks.picker.get({ source = 'explorer' })[1]
--     if not explorer then
--         Snacks.explorer()
--     elseif explorer:is_focused() then
--         explorer:close()
--     else
--         explorer:focus('list')
--     end
-- end, { desc = "File Explorer" })

-- nvim-tree
map('n', '<leader>e', function()
    vim.cmd(vim.bo.filetype == "NvimTree" and "NvimTreeClose" or "NvimTreeFocus")
end, { desc = "NvimTree" })
map('n', '<leader>E', function() vim.cmd("NvimTreeFindFile") end, { desc = "Focus file in NvimTree" })

-- Telescope
-- map('n', '<leader>ff', require('telescope.builtin').find_files, { desc = 'Telescope find files' })
-- map('n', '<leader>fg', require('telescope.builtin').live_grep, { desc = 'Telescope live grep' })
-- map('n', '<leader>fb', require('telescope.builtin').buffers, { desc = 'Telescope buffers' })
-- map('n', '<leader>fh', require('telescope.builtin').help_tags, { desc = 'Telescope help tags' })
-- map('n', '<leader>fdg', require('telescope.builtin').diagnostics, { desc = 'Telescope: Diagnostics' })
-- map('n', '<leader>fr', require('telescope.builtin').lsp_references, { desc = 'Telescope: LSP References' })

-- LSP
-- map('n', '<leader>gd', vim.lsp.buf.definition, { desc = 'LSP: Go to definition' })
-- map('n', '<leader>gD', vim.lsp.buf.declaration, { desc = 'LSP: Go to declaration' })
-- map('n', '<leader>gr', vim.lsp.buf.references, { desc = 'LSP: References' })
-- map('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'LSP: Rename' })

-- snacks
map('n', '<leader>ff', Snacks.picker.files, { desc = "Find files" })
map('n', 'gd', Snacks.picker.lsp_definitions, { desc = "LSP Definitions" })
map('n', 'gD', Snacks.picker.lsp_declarations, { desc = "LSP Declarations" })
map('n', 'grr', Snacks.picker.lsp_references, { desc = "LSP References" })
map('n', 'gri', Snacks.picker.lsp_implementations, { desc = "LSP Implementations" })
map('n', 'grt', Snacks.picker.lsp_type_definitions, { desc = "LSP Type Definitions" })
map('n', '<leader>gs', Snacks.picker.lsp_symbols, { desc = "LSP Symbols" })
map('n', '<leader>fp', Snacks.picker.projects, { desc = 'Projects' })

map('n', '<leader>sb', function() Snacks.picker.lines() end, { desc = 'Buffer Lines' })
map('n', '<leader>sg', function() Snacks.picker.grep() end, { desc = 'Grep' })
map('n', '<leader>sB', function() Snacks.picker.grep_buffers() end, { desc = 'Open Buffers' })
map('n', '<leader>sd', function() Snacks.picker.diagnostics() end, { desc = 'Diagnostics' })
map('n', '<leader>sD', function() Snacks.picker.diagnostics_buffer() end, { desc = 'Buffer Diagnostics' })
map('n', '<leader>sh', function() Snacks.picker.help() end, { desc = 'Help' })
map('n', '<leader>si', function() Snacks.picker.icons() end, { desc = 'Icons' })
map('n', '<leader>sk', function() Snacks.picker.keymaps() end, { desc = 'Keymaps' })
map('n', '<leader>uC', function() Snacks.picker.colorschemes () end, { desc = 'Colorschemes' })
map('n', '<leader>fb', function() Snacks.picker.buffers() end, { desc = 'Buffers' })
map('n', '<leader>bdd', function() Snacks.bufdelete() end, { desc = 'Close buffer' })
map('n', '<leader>bdo', function() Snacks.bufdelete.other() end, { desc = 'Close other buffers' })

map('n', '<leader>lg', function() Snacks.lazygit() end, { desc = 'LazyGit' })
map('n', '<leader>gb', Snacks.picker.git_branches, { desc = 'Git Branches' })
map('n', '<leader>gS', Snacks.picker.git_status, { desc = 'Git Status' })

-- map('n', '<leader>tt', Snacks.terminal.toggle, { desc = 'Terminal toggle' })
-- map('n', '<leader>tl', function() Snacks.terminal.toggle(nil, { count = 102, win = { position = "right" } }) end, { desc = 'Terminal (right)' })
map('n', '<leader>tf', function() Snacks.terminal.toggle(nil, { count = 103, win = { position = "float", border = "solid", wo = { statuscolumn = " " } } }) end, { desc = 'Terminal (float)' })
map('n', '<leader>tt', '<cmd>botright split | terminal<CR>', { desc = 'Terminal (bottom)' })
map('n', '<leader>tl', '<cmd>rightbelow vsplit | terminal<CR>', { desc = 'Terminal (right)' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Leave terminal typing mode' })

-- comments
map("n", "<leader>/", "<Plug>(comment_toggle_linewise_current)", { desc = "Toggle comment" })
map("x", "<leader>/", "<Plug>(comment_toggle_linewise_visual)", { desc = "Toggle comment" })

-- trouble
map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = "Diagnostics (Trouble)" })
map('n', '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = 'Buffer Diagnostics (Trouble)' })
map('n', '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', { desc = 'Symbols (Trouble)' } )
map('n', '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', { desc = 'LSP Definitions / references / ... (Trouble)' })
map('n', '<leader>xL', '<cmd>Trouble loclist toggle<cr>', { desc = 'Location List (Trouble)' })
map('n', '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', { desc = 'Quickfix List (Trouble)' })

-- Format
map('n', '<leader>fmm', function() require('conform').format({ async = false, lsp_format = 'fallback' }) end, { desc = 'Format buffer' })
-- Format and save
map('n', '<leader>fmw', function() require('conform').format({ async = false, lsp_format = 'fallback' }); vim.cmd('write') end, { desc = 'Format and save' })

map('n', '<leader>ph', '<cmd>leftabove vsplit<cr>', { desc = "Split left" })
map('n', '<leader>pj', '<cmd>rightbelow split<cr>', { desc = "Split below" })
map('n', '<leader>pk', '<cmd>leftabove split<cr>', { desc = "Split above" })
map('n', '<leader>pl', '<cmd>rightbelow vsplit<cr>', { desc = "Split right" })
map('n', '<leader>p=', '<C-w>=', { desc = 'Make splits equal' })

map('x', '<leader>w', [[:<C-u>lua MiniSurround.add('visual')<CR>]], { desc = 'Wrap selection', silent = true })

map('n', ']h', function() require('gitsigns').nav_hunk('next') end, { desc = 'Next git change' })
map('n', '[h', function() require('gitsigns').nav_hunk('prev') end, { desc = 'Previous git change' })
map('n', '<leader>gp', function() require('gitsigns').preview_hunk() end, { desc = 'Preview git change' })
map('n', '<leader>grh', function() require('gitsigns').reset_hunk() end, { desc = 'Undo git change' })

map('n', '<C-h>', '<C-w>h', { desc = 'Go to left split' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to split below' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to split above' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to right split' })

-- delete single character without copying into register
map('n', 'x', '"_x')

-- Keep last yanked when pasting
map('x', 'p', 'P', { desc = 'Paste without losing what you copied' })

-- resize mode
map('n', '<leader>r', function()
    local actions = {
        h = 'vertical resize -5',
        l = 'vertical resize +5',
        j = 'resize -2',
        k = 'resize +2',
        ['='] = 'wincmd =',
    }
    while true do
        vim.cmd.redraw()
        vim.api.nvim_echo({ { 'Resize: h/l width, j/k height, = equal, Esc to stop' } }, false, {})
        local ok, key = pcall(vim.fn.getcharstr)
        if not ok or not actions[key] then break end
        vim.cmd(actions[key])
    end
    vim.api.nvim_echo({ { '' } }, false, {})
end, { desc = 'Resize split' })

map('n', '<leader>db', require('dap').toggle_breakpoint, { desc = 'DAP: Set Breakpoint' })
map('n', '<leader>dB', require('dap').clear_breakpoints, { desc = 'DAP: Clear Breakpoints' })
map('n', '<leader>dc', require('dap').continue, { desc = 'DAP: Continue' })
map('n', '<leader>di', require('dap').step_into, { desc = 'DAP: Step Into' })
map('n', '<leader>do', require('dap').step_over, { desc = 'DAP: Step Over' })
map('n', '<leader>dO', require('dap').step_out, { desc = 'DAP: Step Out' } )
map('n', '<leader>dq', require('dap').terminate, { desc = 'DAP: Terminate' })

map('n', '<leader>du', function() require('dapui').toggle() end, { desc = 'DAPUI' })
map({ 'n', 'x' }, '<leader>de', function() require('dapui').eval() end, { desc = 'Evaluate' })

-- map('n', '<leader>dv', function() require('dap-view').toggle() end, { desc = 'DAPView' })
-- map({ 'n', 'x' }, '<leader>de', function() require('dap-view').hover() end, { desc = 'Evaluate' })
