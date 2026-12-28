vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" }, { confirm = false, load = true })

local c = require("catppuccin.palettes").get_palette("mocha")
local function section(fg)
    return { fg = fg, bg = "NONE" }
end

require("lualine").setup({
    options = {
        theme = {
            normal = {
                a = section(c.green),
                b = section(c.subtext0),
                c = section(c.text),
                y = section(c.overlay1),
                z = section(c.text),
            },
            inactive = { c = section(c.overlay1) },
        },
        icons_enabled = false,
        globalstatus = true,
        component_separators = "",
        section_separators = "",
    },
    sections = {
        lualine_a = {
            { "mode", padding = 2, fmt = function(mode) return mode:sub(1, 1) end },
        },
        lualine_b = { "branch" },
        lualine_c = {
            { "filename", path = 0, symbols = { modified = " +", readonly = " -", unnamed = "[No Name]" } },
        },
        lualine_x = {
            { "diagnostics", symbols = { error = "E ", warn = "W ", info = "I ", hint = "H " } },
            { "lsp_status",  icon = "",                                                        show_name = true },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
    },
    extensions = { "nvim-tree", "quickfix" },
})
