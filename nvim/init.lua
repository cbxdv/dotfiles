require("options")
require("keymaps")
require("config.lazy")

-- Diagnostics display
vim.diagnostic.config({
    virtual_text = {
        prefix = "●",
        spacing = 2,
        source = "if_many",
    },
    severity_sort = true,
    underline = true,
})
