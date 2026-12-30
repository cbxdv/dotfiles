return {
	{
		"saghen/blink.cmp",
		dependencies = {
			"saghen/blink.lib",
			"rafamadriz/friendly-snippets",
		},
		build = function()
			require("blink.cmp").build():pwait()
		end,
		opts = {
			keymap = { preset = "enter" },
			completion = { documentation = { auto_show = false } },
			sources = { default = { "lsp", "path", "snippets", "buffer" } },
			fuzzy = { implementation = "rust" },
			cmdline = {
				keymap = { preset = "inherit" },
				completion = { menu = { auto_show = false }, ghost_text = { enabled = false } },
			},
            term = {
                enabled = false
            }
		},
	},
}
