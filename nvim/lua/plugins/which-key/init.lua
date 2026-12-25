vim.pack.add({ "https://github.com/folke/which-key.nvim" }, { confirm = false, load = true })

require("which-key").setup({
    preset = "helix",
    delay = 250,
    icons = { mappings = false },
})
