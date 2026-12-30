-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Consistent 4 space
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.shiftwidth = 4

-- Merge with system clipboard
vim.opt.clipboard = "unnamedplus"

vim.opt.swapfile = false

-- Lines at last
vim.opt.scrolloff = 8
vim.opt.scrolloffpad = 1

-- Some nvim-tree needs
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Black `~` removal
vim.opt.fillchars = { eob = " " }

-- Number line
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"

-- Highligh on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.hl_op() end,
})

