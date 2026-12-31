return {
    {
        "mason-org/mason.nvim",
        opts = {}
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        }
    },
    {
        'jay-babu/mason-nvim-dap.nvim',
        opts = {
            handlers = {
                -- Go: show program output in the REPL panel
                delve = function(config)
                    for _, c in ipairs(config.configurations) do
                        c.outputMode = 'remote'
                    end
                    require('mason-nvim-dap').default_setup(config)
                end,
            },
        },
        dependencies = {
            {
                { 'mason-org/mason.nvim', opts = {} },
                'mfussenegger/nvim-dap'
            }
        }
    }
}
