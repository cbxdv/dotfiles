return {
    {
        "mfussenegger/nvim-dap",
        Lazy = true
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio"
        },
        config = function()
            local dap, dapui = require("dap"), require("dapui")
            dapui.setup()
            dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
            dap.listeners.before.event_exited["dapui"] = function() dapui.close() end
        end,
    },
    -- {
    --     'igorlfs/nvim-dap-view',
    --     dependencies = {
    --         "mfussenegger/nvim-dap",
    --     },
    --     ---@module 'dap-view'
    --     ---@type dapview.Config
    --     opts = {
    --         auto_toggle = "open",
    --         winbar = {
    --             sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "console", "sessions" },
    --             default_section = "scopes"
    --         },
    --         virtual_text = { enabled = true }
    --     }
    -- }
}
