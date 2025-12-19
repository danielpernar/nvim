vim.g.mapleader = " "
local function map(mode, lhs, rhs)
        vim.keymap.set(mode, lhs, rhs, { silent = true })
end


------------------------- GENERAL SETTINGS -------------------------
-- New Tab
map("n", "<leader>t", "<CMD>tabnew<CR>")

-- Switch Tabs
map("n", "<S-l>", "<CMD>tabnext<CR>")
map("n", "<S-h>", "<CMD>tabprevious<CR>")

map("v", "<S-j>", ":m '>+1<CR>gv=gv");
map("v", "<S-k>", ":m '<-2<CR>gv=gv");

-- Delete word using Alt-Backspace
map("i", "<M-BS>", "<C-w>");

-- Turn off search-highlighting after pressing Esc
map("n", "<Esc>", "<cmd>nohlsearch<CR>");

------------------------- PLUGIN SETTINGS -------------------------
-- Neotree
map("n", "<leader>e", "<CMD>Neotree toggle<CR>")

-- ToggleTerm
map("n", "<C-'\'>", "<CMD>ToggleTerm toggle")

