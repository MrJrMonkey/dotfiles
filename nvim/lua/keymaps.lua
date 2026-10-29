-- Get the keymap function
local map = vim.keymap.set

-- Clear search highlights when pressing Space then h
map("n", "<leader>h", "<cmd>nohlsearch<CR>", {
  desc = "Clear Highlights",
})

-- Copy selected text to the system clipboard with Space then y
map({ "n", "v" }, "<leader>y", '"+y', {
  desc = "Copy to clipboard",
})

-- Cut selected text to the system clipboard with Space then d
map({ "n", "v" }, "<leader>d", '"+d', {
  desc = "Cut to clipboard",
})

-- Cut selected text to the system clipboard with Space then d
map("n", "<leader>p", "<cmd>t.<CR>", {
  desc = "Copy and Paste line below",
})
