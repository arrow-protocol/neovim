return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter")
			.install({
				-- core
				"lua",
				"c",
				"cpp",
				-- web
				"html",
				"css",
				"scss",
				"javascript",
				"typescript",
				"tsx",
				"angular",
				"jsdoc",
				"regex",
				-- data/config
				"json",
				"yaml",
				-- shell
				"bash",
				-- git
				"gitcommit",
				"diff",
				-- docs
				"markdown",
				"markdown_inline",
			})
			:wait(300000)

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				if pcall(vim.treesitter.start, args.buf) then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
