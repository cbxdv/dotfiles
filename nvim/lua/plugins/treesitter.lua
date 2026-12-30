return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			ts.install({
				"bash",
				"c",
				"cpp",
				"css",
				"csv",
				"diff",
				"dockerfile",
				"go",
				"gomod",
				"gosum",
				"helm",
				"html",
				"javascript",
				"json",
				"lua",
				"make",
				"markdown",
				"nginx",
				"python",
				"requirements",
				"rust",
				"sql",
				"styled",
				"swift",
				"terraform",
				"tsx",
				"typescript",
				"xml",
				"yaml",
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function(ev)
					if pcall(vim.treesitter.start, ev.buf) then
						vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})

		end,
	},
}
