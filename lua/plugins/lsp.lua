return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		{
			"mason-org/mason-lspconfig.nvim",
			opts = { ensure_installed = { "angularls", "ts_ls", "lua_ls" } },
		},
		{
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			opts = { ensure_installed = { "stylua", "prettierd" } },
		},
	},
	config = function()
		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})

		vim.lsp.config("angularls", {
			on_attach = function(client)
				client.server_capabilities.renameProvider = false
			end,
		})
	end,
}
