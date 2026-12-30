return {
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({
				options = {
					-- themable = true,
					-- color_icons = true,
                    diagnostics = 'nvim_lsp',
                    always_show_bufferline = false,
					separator_style = "slope",
					offsets = {
						{
							filetype = "neo-tree",
							text = "Neo-tree",
							highlight = "Directory",
							text_align = "left",
						},
						{
							filetype = "NvimTree",
							text = "",
							separator = true,
						},
						{
							filetype = "snacks_layout_box",
						},
					},
					hover = {
						enabled = true,
						delay = 200,
						reveal = { "close" },
					},
				},
			})
		end,
	},
}
