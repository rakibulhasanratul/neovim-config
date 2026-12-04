return {
	-- LazyGit via snacks.nvim
	{
		"folke/snacks.nvim",
		---@type snacks.Config
		opts = {
			lazygit = {
				configure = true,
				config = {
					os = { editPreset = "nvim-remote" },
					gui = {
						nerdFontsVersion = "3",
					},
				},
				theme = {
					[241] = { fg = "Special" },
					activeBorderColor = { fg = "MatchParen", bold = true },
					cherryPickedCommitBgColor = { fg = "Identifier" },
					cherryPickedCommitFgColor = { fg = "Function" },
					defaultFgColor = { fg = "Normal" },
					inactiveBorderColor = { fg = "FloatBorder" },
					optionsTextColor = { fg = "Function" },
					searchingActiveBorderColor = { fg = "MatchParen", bold = true },
					selectedLineBgColor = { bg = "Visual" },
					unstagedChangesColor = { fg = "DiagnosticError" },
				},
			},
		},
		keys = {
			{
				"<leader>lg",
				function()
					Snacks.lazygit.open()
				end,
				desc = "LazyGit",
			},
			{
				"<leader>gf",
				function()
					Snacks.lazygit.log()
				end,
				desc = "LazyGit Repo History",
			},
			{
				"<leader>gF",
				function()
					Snacks.lazygit.log_file()
				end,
				desc = "LazyGit Current File History",
			},
		},
		config = function(_, opts)
			require("snacks").setup(opts)
		end,
	},

	-- Git signs
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("gitsigns").setup({
				signs = {
					add = { text = "│" },
					change = { text = "│" },
					delete = { text = "_" },
					topdelete = { text = "‾" },
					changedelete = { text = "~" },
				},
				on_attach = function(bufnr)
					local gs = package.loaded.gitsigns
					local map = vim.keymap.set

					-- Navigation
					map("n", "]c", function()
						if vim.wo.diff then
							return "]c"
						end
						vim.schedule(function()
							gs.next_hunk()
						end)
						return "<Ignore>"
					end, { expr = true, buffer = bufnr, desc = "Next git hunk" })

					map("n", "[c", function()
						if vim.wo.diff then
							return "[c"
						end
						vim.schedule(function()
							gs.prev_hunk()
						end)
						return "<Ignore>"
					end, { expr = true, buffer = bufnr, desc = "Previous git hunk" })

					-- Actions
					map("n", "<leader>hs", gs.stage_hunk, { buffer = bufnr, desc = "[H]unk [S]tage" })
					map("n", "<leader>hr", gs.reset_hunk, { buffer = bufnr, desc = "[H]unk [R]eset" })
					map("n", "<leader>hp", gs.preview_hunk, { buffer = bufnr, desc = "[H]unk [P]review" })
					map("n", "<leader>hb", function()
						gs.blame_line({ full = true })
					end, { buffer = bufnr, desc = "[H]unk [B]lame line" })
					map("n", "<leader>gd", gs.diffthis, { buffer = bufnr, desc = "[G]it [D]iff this" })
					map("n", "<leader>gD", "<cmd>diffoff!<cr>", { buffer = bufnr, desc = "[G]it [D]iff off" })
				end,
			})
		end,
	},
	-- Git Conflict management
	{
		"akinsho/git-conflict.nvim",
		version = "*",
		event = { "BufReadPost", "BufNewFile" },
		keys = {
			{ "<leader>gco", "<cmd>GitConflictChooseOurs<cr>", desc = "[G]it [C]onflict Choose [O]urs" },
			{ "<leader>gct", "<cmd>GitConflictChooseTheirs<cr>", desc = "[G]it [C]onflict Choose [T]heirs" },
			{ "<leader>gcb", "<cmd>GitConflictChooseBoth<cr>", desc = "[G]it [C]onflict Choose [B]oth" },
			{ "<leader>gcn", "<cmd>GitConflictChooseNone<cr>", desc = "[G]it [C]onflict Choose [N]one" },
			{ "[x", "<cmd>GitConflictPrevConflict<cr>", desc = "Previous Conflict" },
			{ "]x", "<cmd>GitConflictNextConflict<cr>", desc = "Next Conflict" },
		},
		config = function()
			require("git-conflict").setup({
				default_mappings = true,
				disable_diagnostics = false,
				highlights = {
					incoming = "DiffAdd",
					current = "DiffText",
				},
			})
		end,
	},
}
