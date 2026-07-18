return {
    {
        "saghen/blink.cmp",
        dependencies = {
            "saghen/blink.lib",
            -- "rafamadriz/friendly-snippets"
        },
        build = function()
            require('blink.cmp').build():pwait()
        end,
        opts = {
            keymap = { preset = 'default' },
            completion = {
                documentation = { auto_show = true },
                list = { selection = { preselect = false, auto_insert = true } },
                ghost_text = { enabled = true },
            },
            sources = { 
                default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
                providers = {
                    lazydev = { name = 'lazydev', module = 'lazydev.integrations.blink', score_offset = 100 }
                },
            },
            fuzzy = { implementation = "rust" },
            signature = { enabled = true }
        }
    }
}
