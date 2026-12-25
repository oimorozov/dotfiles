vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({ "https://github.com/nvim-tree/nvim-tree.lua" }, { confirm = false, load = true })

require("nvim-tree").setup({
    view = { width = 32 },
    renderer = {
        root_folder_label = function() return "  .." end,
        group_empty = true,
        indent_markers = { enable = true },
    },
    update_focused_file = { enable = true },
    filters = {
        dotfiles = false,
        git_clean = false,
        no_buffer = false,
        custom = {},
        exclude = {},
    },
    git = {
        enable = true,
        ignore = false,
        show_on_dirs = true,
        show_on_open_dirs = true,
        timeout = 400,
    },
})
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Файловое дерево" })
