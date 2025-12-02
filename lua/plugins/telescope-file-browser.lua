return {
  "nvim-telescope/telescope-file-browser.nvim",
  dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
  -- keys = {
  --   {
  --     "<leader>sf",
  --     function()
  --       -- require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
  --       require("telescope").extensions.file_browser.file_browser()
  --     end,
  --     desc = "Файловый манагер",
  --   },
  -- },
  config = function()
    local fb_actions = require("telescope").extensions.file_browser.actions
    local actions = require("telescope.actions")

    -- Настройка расширения
    require("telescope").setup({
      extensions = {
        file_browser = {
          respect_gitignore = false,
          -- Опционально: можно задать стандартные настройки
          hijack_netrw = true, -- заменить netrw на file_browser
          grouped = true, -- группировать файлы и папки
          -- theme = "dropdown", -- или "ivy", "center", и т.д.
          mappings = {
            ["i"] = {
              -- your custom insert mode mappings
            },
            ["n"] = {
              -- your custom normal mode mappings
              -- ["o"] = fb_actions.open, -- ← гарантируем, что 'o' работает в normal-режиме
              ["o"] = actions.select_default,
            },
          },
        },
      },
    })
    require("telescope").load_extension("file_browser")
  end,
  -- opts = {},
  -- opts = {
  --   extensions = {
  --     file_browser = {
  --       theme = "ivy",
  --     },
  --   },
  -- },
}
