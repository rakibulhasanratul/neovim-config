return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_fallback = true })
			end,
			mode = { "n", "v" },
			desc = "[C]ode [F]ormat",
		},
	},

	config = function()
		require("conform").setup({
			formatters_by_ft = {
				python = { "ruff_format" },
				javascript = { "biome" },
				typescript = { "biome" },
				javascriptreact = { "biome" },
				typescriptreact = { "biome" },
				json = { "biome" },
				css = { "biome" },
				html = { "biome" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				lua = { "stylua" },
				markdown = { "markdownlint" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true,
			},
		})
	end,
}
