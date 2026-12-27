vim.pack.add({ "https://github.com/folke/tokyonight.nvim" }, { confirm = false, load = true })

require("tokyonight").setup({
    style = "night",
    transparent = true,
    styles = {
        comments = { italic = false },
        sidebars = "transparent",
        floats = "transparent",
    },
    on_colors = function(c)
        c.bg = "#000000"
        c.bg_dark = c.bg
        c.bg_popup = c.bg
        c.bg_statusline = c.none
    end,
})

vim.cmd.colorscheme("tokyonight-night")
