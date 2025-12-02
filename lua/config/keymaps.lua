-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap

-- keymap.set("n", "<leader>sf", function()
keymap.set("n", "<leader>fb", function()
  require("telescope").extensions.file_browser.file_browser({
    initial_mode = "normal",
  })
end, { desc = "File Browser" })

-- Открывать в папке текущего буфера
keymap.set("n", "<leader>fc", function()
  require("telescope").extensions.file_browser.file_browser({
    path = "%:p:h",
    select_buffer = true,
    initial_mode = "normal",
  })
end, { desc = "File Browser (Current Dir)" })

keymap.set("n", "sf", function()
  require("telescope").extensions.file_browser.file_browser({
    path = "%:p:h",
    select_buffer = true,
    initial_mode = "normal",
  })
end, { desc = "File Browser (Current Dir)" })

keymap.set("i", "fd", "<esc>")

--
--
--

local map = LazyVim.safe_keymap_set

-- tabs
-- map("n", "<leader>tl", "<cmd>tablast<cr>", { desc = "Last Tab" })
-- map("n", "<leader>to", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
-- map("n", "<leader>tf", "<cmd>tabfirst<cr>", { desc = "First Tab" })
-- map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New Tab" })
-- map("n", "<leader>td", "<cmd>tabclose<cr>", { desc = "Close Tab" })
--
-- -- перемещение на следующею вкладку
-- map("n", "<leader>t]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
-- map("n", "<leader>tl", "<cmd>tabnext<cr>", { desc = "Next Tab" })
-- map("n", "<leader>tk", "<cmd>tabnext<cr>", { desc = "Next Tab" })
--
-- -- перемещение на предыдущую вкладку
-- map("n", "<leader>t[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
-- map("n", "<leader>th", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
-- map("n", "<leader>tj", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- my custom Tabs
map("n", "te", ":tabedit<Return>", { silent = true })
map("n", "td", ":tabclose<Return>", { silent = true })
map("n", "tn", ":tabnew<Return>", { silent = true })
map("n", "th", ":tabfirst<Return>", { silent = true })
map("n", "tk", ":tabnext<Return>", { silent = true })
map("n", "tj", ":tabprev<Return>", { silent = true })
map("n", "tl", ":tablast<Return>", { silent = true })
map("n", "tc", ":tabnew %<Return>", { silent = true })

map("n", "<leader>h", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

--
-- gitdiff
--
map("n", "<leader>;d", ":DiffviewOpen<Return>", { silent = true })
map("n", "<leader>;h", ":DiffviewFileHistory %<Return>", { silent = true })
