return {
    -- {
    --     "startup-nvim/startup.nvim",
    --     dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim", "nvim-telescope/telescope-file-browser.nvim" },
    --     config = function()
    --         require "startup".setup()
    --     end
    -- }
    -- {
    --     "goolord/alpha-nvim",
    --     config = function()
    --         require'alpha'.setup(require'alpha.themes.dashboard'.config)
    --     end
    -- }
    {
        "nvimdev/dashboard-nvim",
        dependencies = { { 'nvim-tree/nvim-web-devicons' } },
        event = 'VimEnter',
        config = function()
            require('dashboard').setup({
                theme = 'doom',
                config = {
                    vertical_center = true,
                    header = {
                        "",
                        "",
                        "",
                        " |\\/\\/\\/| ",
                        " |      | ",
                        " |      | ",
                        " | (o)(o) ",
                        " C      _) ",
                        "  | ,___| ",
                        "  |   /   ",
                        " /____\\   ",
                        "/      \\  ",
                        "",
                        "",
                        "",
                    },
                    center = {
                        {
                            icon = "  ",
                            icon_hl = "Title",
                            desc = "Recently opened files",
                            desc_hl = "String",
                            key = "r",
                            key_hl = "Number",
                            key_format = " %s",
                            action = "Telescope oldfiles",
                        },
                        {
                            icon = "  ",
                            icon_hl = "Title",
                            desc = "Find File",
                            desc_hl = "String",
                            key = "f",
                            key_hl = "Number",
                            key_format = " %s",
                            action = "Telescope find_files",
                        },
                        {
                            icon = "  ",
                            icon_hl = "Title",
                            desc = "File Browser",
                            desc_hl = "String",
                            key = "e",
                            key_hl = "Number",
                            key_format = " %s",
                            action = "NvimTreeToggle",
                        },
                        {
                            icon = "  ",
                            icon_hl = "Title",
                            desc = "Find Word",
                            desc_hl = "String",
                            key = "w",
                            key_hl = "Number",
                            key_format = " %s",
                            action = "Telescope live_grep",
                        },
                        {
                            icon = "  ",
                            icon_hl = "Title",
                            desc = "Open Personal dotfiles",
                            desc_hl = "String",
                            key = "d",
                            key_hl = "Number",
                            key_format = " %s",
                            action = "edit ~/.config/nvim/init.lua",
                        },
                    },
                    footer = {},
                }
            })
        end
    }
}
