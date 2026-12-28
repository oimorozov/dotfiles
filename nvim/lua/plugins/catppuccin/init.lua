vim.pack.add({
    { name = "catppuccin", src = "https://github.com/catppuccin/nvim" },
}, { confirm = false, load = true })

require("catppuccin").setup({
    flavour = "mocha",
    transparent_background = true,
    float = { transparent = true },
    styles = { comments = {} },
    color_overrides = {
        mocha = {
            base = "#000000",
            mantle = "#000000",
            crust = "#000000",
        },
    },
    custom_highlights = function(c)
        return {
            WinSeparator = { fg = c.surface0 },
            NvimTreeWinSeparator = { link = "WinSeparator" },
        }
    end,
})

vim.cmd.colorscheme("catppuccin-mocha")

-- Цвета встроенного терминала совпадают с Catppuccin Mocha в Ghostty.
local c = require("catppuccin.palettes").get_palette("mocha")
local ansi = {
    c.surface1, c.red, c.green, c.yellow, c.blue, c.pink, c.teal, c.subtext1,
    c.surface2, "#f7aec2", "#c2ecbf", "#fcd682", "#aeccfc", "#f398da", "#b1eae1", c.subtext0,
}
for i, color in ipairs(ansi) do
    vim.g["terminal_color_" .. (i - 1)] = color
end
