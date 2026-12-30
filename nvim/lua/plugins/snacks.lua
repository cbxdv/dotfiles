return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
            animate = {
                duration = 5
            },
			-- bigfile = { enabled = true },
			dashboard = {
                enabled = true,
                preset = {
                    header = [[]]
                }
            },
			-- explorer = { enabled = true },
			indent = { enabled = true },
			input = { enabled = true },
			picker = {
				enabled = true,
				sources = {
					colorschemes = {
						confirm = function(picker, item)
							picker:close()
							if item then
								picker.preview.state.colorscheme = nil
								vim.schedule(function()
									vim.cmd.colorscheme(item.text)
									require("config.theme").save(item.text)
								end)
							end
						end,
					},
                    -- lsp_symbols = {
                    --     filter = { default = true, lua = true },
                    -- }
				},
			},
			notifier = { enabled = true },
			-- quickfile = { enabled = true },
			-- scope = { enabled = true },
			scroll = { enabled = true },
			statuscolumn = { enabled = true },
			-- words = { enabled = true },
		},
	},
}
