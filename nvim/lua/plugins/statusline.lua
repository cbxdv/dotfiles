return {
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup{
                options = {
                    theme = "catppuccin-mocha",
                    icons_enabled = true,
                    component_separators = "",
                    section_separators = "",
                    globalstatus = true,
                },
                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = { "diagnostics", "filetype" },
                    lualine_y = { "location" },
                    lualine_z = { function() return os.date("%H:%M") end },
                },
            }
            vim.opt.laststatus = 3
        end
    }
}
