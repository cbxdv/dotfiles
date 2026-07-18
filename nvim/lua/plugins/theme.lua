return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        lazy = false,
        config = function()
            require("catppuccin").setup({
                default_integrations = true,
                auto_integrations = true,
                integrations = {
                    nvimtree = true,
                }
            })
            vim.cmd.colorscheme("catppuccin-mocha")
        end
    }
}
