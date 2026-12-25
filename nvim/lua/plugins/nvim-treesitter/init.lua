vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
}, { confirm = false, load = true })

-- Для Lua Neovim уже включает Tree-sitter самостоятельно.
local languages = { "python", "c", "cpp", "go" }
local group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true })

-- Для сборки парсеров нужен :MasonInstall tree-sitter-cli.
if vim.fn.executable("tree-sitter") == 1 then
    local ts = require("nvim-treesitter")
    ts.install(languages)
    vim.api.nvim_create_autocmd("PackChanged", {
        group = group,
        callback = function(event)
            if event.data.spec.name == "nvim-treesitter" and event.data.kind == "update" then
                ts.update(languages)
            end
        end,
    })
end

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = languages,
    callback = function(event)
        if vim.treesitter.language.add(event.match) then
            vim.treesitter.start(event.buf)
        end
    end,
})
