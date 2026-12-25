require("plugins.plenary")
vim.pack.add({ "https://github.com/nvim-telescope/telescope.nvim" }, { confirm = false, load = true })

require("telescope").setup({
    defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
    },
    pickers = {
        find_files = { hidden = true },
    },
})

local telescope = require("telescope.builtin")
local map = vim.keymap.set
map("n", "<leader>ff", telescope.find_files, { desc = "Найти файл" })
map("n", "<leader>fg", telescope.live_grep, { desc = "Поиск по тексту" })
map("n", "<leader>fb", telescope.buffers, { desc = "Открытые буферы" })
