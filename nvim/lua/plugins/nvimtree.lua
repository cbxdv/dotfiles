return {
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local function on_attach(bufnr)
                local api = require("nvim-tree.api")

                -- apply all the built-in default mappings
                api.map.on_attach.default(bufnr)

            end

            require("nvim-tree").setup{
                on_attach = on_attach,
                filters = {
                    dotfiles = false
                },
                renderer = {
                    root_folder_label = false
                }
            }
        end
    }
}
