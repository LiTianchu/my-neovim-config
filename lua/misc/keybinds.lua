-- Grab single or multiple lines
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv") -- Alt-j to move down
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv") -- Alt-k to move up

-- Remap ESC
vim.keymap.set("i", "jk", "<ESC>", { desc = "Escape from insert mode" })

-- Remap horizontal navigation
vim.keymap.set("n", "L", "$", { desc = "Move to end of line" })
vim.keymap.set("n", "H", "^", { desc = "Move to beginning of line" })
vim.keymap.set("v", "L", "$", { desc = "Move to end of line" })
vim.keymap.set("v", "H", "^", { desc = "Move to beginning of line" })

-- Neotree
vim.keymap.set("n", "<leader>nt", ":Neotree right toggle reveal<CR>", { desc = "Toggle Neotree" })
vim.keymap.set("n", "<leader>nb", ":Neotree right show buffers<CR>", { desc = "Show Neotree open buffers" })
vim.keymap.set("n", "<leader>ng", ":Neotree show git_status<CR>", { desc = "Show git status" })
vim.keymap.set("n", "<leader>nh", ":h Neo-tree<CR>", { desc = "Open help manual for Neo-tree" })
vim.keymap.set("n", "<leader>nf", ":Neotree float toggle reveal<CR>", { desc = "Neo-tree (float)" })

-- LSP Navigation
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>gl", vim.lsp.buf.declaration, { desc = "Go to Declaration" })
vim.keymap.set("n", "<leader>gt", vim.lsp.buf.type_definition, { desc = "Go to Type Definition" })
vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, { desc = "Go to Implementation" })
vim.keymap.set(
	"n",
	"<leader>gdh",
	":belowright split | lua vim.lsp.buf.definition()<CR>",
	{ desc = "Go to Definition (Horizontal Split)" }
)
vim.keymap.set(
	"n",
	"<leader>gdv",
	":vsplit | lua vim.lsp.buf.definition()<CR>",
	{ desc = "Go to Definition (Vertical Split)" }
)
vim.keymap.set(
	"n",
	"<leader>gdt",
	":tab split | lua vim.lsp.buf.definition()<CR>",
	{ desc = "Go to Definition (New Tab)" }
)

-- LSP Code Actions and Refactoring
vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
vim.keymap.set("n", "<leader><F2>", vim.lsp.buf.rename, { desc = "LSP Rename" })
vim.keymap.set("n", "<F12>", vim.lsp.buf.references, { desc = "LSP References" })
vim.keymap.set("n", "<leader>F", vim.lsp.buf.format, { desc = "LSP Format" })
vim.keymap.set("n", "fk", vim.diagnostic.open_float, { desc = "Show Diagnostics" })

-- Window navigation (Leader + h/j/k/l)
vim.keymap.set("n", "<leader>h", ":wincmd h<CR>", { desc = "Go to left window" })
vim.keymap.set("n", "<leader>l", ":wincmd l<CR>", { desc = "Go to right window" })
vim.keymap.set("n", "<leader>j", ":wincmd j<CR>", { desc = "Go to lower window" })
vim.keymap.set("n", "<leader>k", ":wincmd k<CR>", { desc = "Go to upper window" })
vim.keymap.set("n", "<leader>w", ":wincmd w<CR>", { desc = "Go to next window" })

-- Resize windows (Ctrl + Arrow Keys)
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Split windows (Alt + h / v)
vim.keymap.set("n", "<A-h>", ":split<CR>", { desc = "Horizontal Split" })
vim.keymap.set("n", "<A-v>", ":vsplit<CR>", { desc = "Vertical Split" })

-- Terminal mode: Exit with Esc
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
-- Horizontal split terminal
vim.keymap.set("n", "<leader>t", ":split | term<CR>", {})
