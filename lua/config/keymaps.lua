local map = vim.keymap.set

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- splits shortcurts
map("n", "<leader>sv", "<C-w>v<C-w>l", { desc = "[S]plit [V]ertically and move right" })
map("n", "<leader>sh", "<C-w>s<C-w>j", { desc = "[S]plit [H]orizontally and move down" })
map("n", "<leader>se", "<C-w>=", { desc = "[S]plits [E]qual size" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "[S]plit Close (e[x]it)" })
map("n", "<leader>so", "<cmd>only<CR>", { desc = "[S]plit Keep [O]nly current" })

-- Resize windows with arrows
map("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Better indenting (stay in visual mode)
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move selected lines up/down (Visual mode)
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Keep cursor centered while scrolling/searching
map("n", "J", "mzJ`z", { desc = "Join lines (cursor stays)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- Paste over without losing yank (legendary remap)
map("x", "<leader>p", [["_dP]], { desc = "[P]aste without yanking" })

-- Yank to system clipboard only when using <leader>y / Y
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "[Y]ank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "[Y]ank line to system clipboard" })

-- Delete without affecting yank register
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "[D]elete to black hole" })

-- Disable Q (Ex mode)
map("n", "Q", "<nop>", { desc = "Disabled Ex mode" })

-- Search and replace current word (built-in Vim command)
map(
	"n",
	"<leader>fs",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = "[F]ind [S]ubstitute (built-in)" }
)

-- Make current file executable
map("n", "<leader>mx", "<cmd>!chmod +x %<CR>", { silent = true, desc = "[M]ake file e[x]ecutable" })

-- Re-indent a paragraph and return
map("n", "=ap", "ma=ap'a", { desc = "Re-indent paragraph" })

-- Quick save
map("n", "<leader>w", ":w<CR>", { desc = "[W]rite (save) file" })

-- Clear search highlighting
map("n", "<Esc>", ":noh<CR>", { desc = "Clear search highlighting" })

-- Quick quit
map("n", "<leader>q", ":q<CR>", { desc = "[Q]uit" })
map("n", "<leader>Q", ":qa!<CR>", { desc = "[Q]uit all without saving" })

-- Terminal mode: Esc twice to exit to Normal mode
map("t", "<Esc><Esc>", [[<C-\><C-N>]], { noremap = true, silent = true })

-- Undo tree (built-in in Neovim 0.12)
map("n", "<leader>u", function()
	vim.cmd.packadd("nvim.undotree")
	require("undotree").open()
end, { desc = "Toggle [U]ndo Tree" })

-- Incremental selection (Neovim 0.12 built-in)
map("n", "<CR>", "van", { remap = true, desc = "Incremental selection: select" })
map("n", "<BS>", "vin", { remap = true, desc = "Incremental selection: select inner" })
map("v", "<CR>", "an", { remap = true, desc = "Incremental selection: expand" })
map("v", "<BS>", "in", { remap = true, desc = "Incremental selection: shrink" })
