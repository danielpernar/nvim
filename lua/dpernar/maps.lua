vim.g.mapleader = " "
local function map(mode, lhs, rhs, opts)
    opts = opts or { silent = true }
    vim.api.nvim_set_keymap(mode, lhs, rhs, opts)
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

-- Rename variable
map("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

------------------------- PLUGIN SETTINGS -------------------------
-- Neotree
map("n", "<leader>e", "<CMD>Neotree toggle<CR>")

-- ToggleTerm
map("n", "<C-\\>", "<CMD>ToggleTerm toggle<CR>")
map("t", "<C-\\>", [[<C-\><C-n><CMD>ToggleTerm toggle<CR>]])

-- Telescope
map('n', '<leader>sf', "<CMD>lua require('telescope.builtin').find_files()<CR>")
map('n', '<leader>sg', "<CMD>lua require('telescope.builtin').live_grep()<CR>")
map('n', '<leader>sb', "<CMD>lua require('telescope.builtin').buffers()<CR>")
map('n', '<leader>sh', "<CMD>lua require('telescope.builtin').help_tags()<CR>")
vim.keymap.set('n', '<leader>sp', function()
    require('telescope.builtin').grep_string({ search = vim.fn.input("Grep > ") })
end, { noremap = true, silent = true })

-- Undotree
-- map("n", "<leader>u", "<CMD>UndotreeToggle<CR>")

-- Show diagnostics in a floating window
-- vim.keymap.set('n', 'cd', vim.diagnostic.open_float, { desc = "Show diagnostic error messages" })
