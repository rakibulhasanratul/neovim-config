return {
	"folke/snacks.nvim",
	opts = {
		explorer = { enabled = true },
		picker = {
			sources = {
				files = {
					cmd = "rg",
				},
				explorer = {
					hidden = true,
					ignored = true,
					icons = {
						tree = {
							vertical = " ",
							middle = " ",
							last = " ",
						},
					},
					layout = {
						layout = {
							position = "right",
							width = 50,
						},
					},
				},
			},
		},
	},
	keys = {
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "Toggle file [E]xplorer",
		},
	},
}
