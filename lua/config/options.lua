-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- TODO: это опасно, лучше сделать подругому
--
-- разрешает запускать exrc файлы (.nvim.lua, .nvimrc, .exrc) при запуске nvim
--
-- vim.o.exrc = true

--
-- python
--
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
