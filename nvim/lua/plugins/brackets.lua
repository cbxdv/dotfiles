return {
	-- {
	-- 	"windwp/nvim-autopairs",
	-- 	event = "InsertEnter",
	-- 	config = true,
	-- },
    {
        'nvim-mini/mini.pairs',
        version = '*',
        opts = {}
    },
    {
        'nvim-mini/mini.surround',
        version = false,
        opts = {
            mappings = {
                add = "",
                delete = "",
                replace = "",
                find = "",
                find_left = "",
                highlight = "",
            },
        }
    }

}
