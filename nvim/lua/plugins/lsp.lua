return {
    {
        "neovim/nvim-lspconfig",
    },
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
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            -- to silence the `vim` global
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                    },
                },
            })

            require("mason-lspconfig").setup{
                ensure_installed = {
                    "clangd",
                    "jdtls",
                    "ts_ls",
                    "pyright",
                    "gopls",
                    "rust_analyzer",
                    "bashls",
                    "html",
                    "cssls",
                    "jsonls",
                    "terraformls",
                    "lua_ls",
                },
                automatic_enable = true
            }
        end
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        config = function()
            require('mason-tool-installer').setup{
                ensure_installed = {
                    "clang-format",
                    "google-java-format",
                    "prettierd",
                    "ruff",
                    "goimports",
                    "shfmt",
                    "stylua",
                },
                auto_update = true,
                start_delay = 5000
            }
        end
    },
    {
        -- lsp notifications
        "j-hui/fidget.nvim",
        opts = {},
        config = function()
            require("fidget").setup{}
        end
    },
    {
        -- for nvim lua editing
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } }
            }
        }
    }
}
