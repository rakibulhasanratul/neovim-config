return {
	-- Main LSP Configuration
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "j-hui/fidget.nvim", opts = {} },
		"saghen/blink.cmp",
		"folke/snacks.nvim",
		-- LSP file operations support
		{
			"antosha417/nvim-lsp-file-operations",
			dependencies = { "nvim-lua/plenary.nvim" },
			event = "InsertEnter",
		},
	},
	config = function()
		-- Server-specific configs live in after/lsp/<name>.lua and are merged
		-- automatically on top of the defaults shipped by nvim-lspconfig.

		-- Every enabled server has a config file in after/lsp/<name>.lua, so
		-- the file names are the single source of truth for the server list.
		local function lsp_servers()
			local names = {}
			for file in vim.fs.dir(vim.fn.stdpath("config") .. "/after/lsp") do
				if file:match("%.lua$") then
					table.insert(names, (file:gsub("%.lua$", "")))
				end
			end
			table.sort(names)
			return names
		end

		-- LspAttach autocommand for keymaps
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
			callback = function(event)
				local map = vim.keymap.set

				-- Navigation
				map("n", "gd", vim.lsp.buf.definition, { buffer = event.buf, desc = "[G]oto [D]efinition" })
				map("n", "gD", vim.lsp.buf.declaration, { buffer = event.buf, desc = "[G]oto [D]eclaration" })
				map("n", "gi", vim.lsp.buf.implementation, { buffer = event.buf, desc = "[G]oto [I]mplementation" })
				map("n", "gr", vim.lsp.buf.references, { buffer = event.buf, desc = "[G]oto [R]eferences" })
				map("n", "gt", vim.lsp.buf.type_definition, { buffer = event.buf, desc = "[G]oto [T]ype Definition" })

			-- Document symbols
			map({ "n", "v" }, "gO", function()
				---@cast Snacks Snacks
				Snacks.picker.lsp_symbols()
			end, { buffer = event.buf, desc = "[G]oto D[O]cument Symbols" })

			-- Workspace symbols
			map({ "n", "v" }, "gW", function()
				---@cast Snacks Snacks
				Snacks.picker.lsp_workspace_symbols()
			end, { buffer = event.buf, desc = "[G]oto [W]orkspace Symbols" })

				-- Documentation
				map("n", "<leader>k", vim.lsp.buf.hover, { buffer = event.buf, desc = "Hover documentation" })
				map(
					{ "n", "i" },
					"<C-Space>",
					vim.lsp.buf.signature_help,
					{ buffer = event.buf, desc = "Signature help" }
				)

				-- Code actions
				map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = event.buf, desc = "[C]ode [A]ction" })

				-- Rename
				map("n", "<leader>rn", vim.lsp.buf.rename, { buffer = event.buf, desc = "[R]e[n]ame" })

				-- Diagnostics
				map("n", "[d", function()
					vim.diagnostic.jump({ count = -1 })
				end, { buffer = event.buf, desc = "Previous [D]iagnostic" })
				map("n", "]d", function()
					vim.diagnostic.jump({ count = 1 })
				end, { buffer = event.buf, desc = "Next [D]iagnostic" })
				map("n", "<leader>ld", vim.diagnostic.open_float, { buffer = event.buf, desc = "[L]SP [D]iagnostic" })
				map("n", "<leader>cl", "<cmd>LspInfo<cr>", { buffer = event.buf, desc = "[C]heck [L]SP Info" })
				map("n", "<leader>lr", "<cmd>lsp restart<cr>", { buffer = event.buf, desc = "[L]SP [R]estart" })

				-- Highlight references under cursor
				local client = vim.lsp.get_client_by_id(event.data.client_id)
				if
					client
					and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf)
				then
					local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
					vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
						buffer = event.buf,
						group = highlight_augroup,
						callback = vim.lsp.buf.document_highlight,
					})

					vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
						buffer = event.buf,
						group = highlight_augroup,
						callback = vim.lsp.buf.clear_references,
					})

					vim.api.nvim_create_autocmd("LspDetach", {
						group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
						callback = function(event2)
							vim.lsp.buf.clear_references()
							vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = event2.buf })
						end,
					})
				end
			end,
		})

		-- Diagnostic configuration
		vim.diagnostic.config({
			severity_sort = true,
			float = { border = "rounded", source = true },
			underline = true,
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "",
					[vim.diagnostic.severity.WARN] = "",
					[vim.diagnostic.severity.INFO] = "",
					[vim.diagnostic.severity.HINT] = "",
				},
			} or {},
			virtual_text = {
				source = "if_many",
				spacing = 2,
				format = function(diagnostic)
					return diagnostic.message
				end,
			},
		})

		-- Global defaults: share blink.cmp completion capabilities with every server
		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})

		vim.lsp.enable(lsp_servers())
	end,
}
