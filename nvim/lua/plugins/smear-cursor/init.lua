vim.pack.add({ "https://github.com/sphamba/smear-cursor.nvim" }, { confirm = false, load = true })

vim.opt.guicursor:append("a:Cursor")

require("smear_cursor").setup({
    time_interval = 10,
    stiffness = 0.65,
    trailing_stiffness = 0.42,
    damping = 0.9,
    stiffness_insert_mode = 0.7,
    trailing_stiffness_insert_mode = 0.55,
    max_length_insert_mode = 5,
})
