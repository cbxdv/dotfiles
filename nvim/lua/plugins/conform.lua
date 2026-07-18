return {
    {
        "stevearc/conform.nvim",
        cmd = { "ConformInfo" },
        opts = {
            formatters_by_ft = {
                c = { "clang-format" },
                cpp = { "clang-format" },
                java = { "google-java-format" },
                javascript      = { "prettierd", "prettier", stop_after_first = true },
                typescript      = { "prettierd", "prettier", stop_after_first = true },
                javascriptreact = { "prettierd", "prettier", stop_after_first = true },
                typescriptreact = { "prettierd", "prettier", stop_after_first = true },
                html = { "prettierd", "prettier", stop_after_first = true },
                css  = { "prettierd", "prettier", stop_after_first = true },
                json = { "prettierd", "prettier", stop_after_first = true },
                jsonc = { "prettierd", "prettier", stop_after_first = true },
                python = { "ruff_format" },
                go = { "goimports", "gofmt" },
                rust = { "rustfmt" },
                sh = { "shfmt" },
                bash = { "shfmt" },
                dart = { "dart_format" },
                terraform = { "terraform_fmt" },
                tf = { "terraform_fmt" },
                hcl = { "terraform_fmt" },
                lua = { "stylua" },
            },
        },
    }
}
