require("options")

require("config.lazy")

require("config.theme").load()

require('keybinds')

vim.diagnostic.config({
    virtual_text = {
        prefix = "●",
        spacing = 2,
        source = "if_many",
    },
    severity_sort = true,
    underline = true,
})

