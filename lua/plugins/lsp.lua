return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"mason-org/mason.nvim",
			opts = {
				ui = {
					backdrop = 100,
				},
			},
		},
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				local function map(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
				end
				map("<leader>d", vim.diagnostic.open_float, "Line diagnostics")
			end,
		})

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})

		vim.lsp.config("clangd", {
			cmd = {
				"clangd",
				"--query-driver=C:/ProgramData/mingw64/mingw64/bin/g++.exe",
				"--header-insertion=never",
			},
		})

		require("mason-lspconfig").setup({
			ensure_installed = { "clangd", "lua_ls" },
		})

		require("mason-tool-installer").setup({
			ensure_installed = { "stylua" },
		})
	end,
}
