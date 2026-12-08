return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			globalstatus = true,
		},
		sections = {
			lualine_x = {
				{
					function()
						return vim.trim(vim.b.gitsigns_blame_line or "")
					end,
					color = "Comment",
				},
				"filetype",
			},
		},
	},
}
