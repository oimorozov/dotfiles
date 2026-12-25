vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/neovim/nvim-lspconfig",
}, { confirm = false, load = true })

local telescope = require("telescope.builtin")

vim.diagnostic.config({
    severity_sort = true,
    update_in_insert = false,
    underline = false,
    virtual_text = false,
    virtual_lines = false,
    float = { source = "if_many", border = "rounded" },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "●",
            [vim.diagnostic.severity.WARN] = "●",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "●",
        },
    },
})

local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("lua_ls", {
    capabilities = capabilities,
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            completion = { callSnippet = "Replace" },
            diagnostics = { globals = { "vim" } },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
            telemetry = { enable = false },
            hint = { enable = true },
        },
    },
})

vim.lsp.config("clangd", {
    capabilities = capabilities,
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
        "--header-insertion=iwyu",
        "--function-arg-placeholders=true",
        "--fallback-style=WebKit",
    },
})

vim.lsp.config("basedpyright", {
    capabilities = capabilities,
    settings = {
        basedpyright = {
            analysis = {
                typeCheckingMode = "standard",
            },
        },
    },
})

vim.lsp.config("ruff", {
    capabilities = capabilities,
    on_attach = function(client)
        -- За типы и документацию по K отвечает BasedPyright.
        client.server_capabilities.hoverProvider = false
    end,
})

vim.lsp.config("gopls", {
    capabilities = capabilities,
})

require("mason").setup({
    ui = { border = "rounded" },
})
local servers = { "lua_ls", "clangd", "basedpyright", "ruff", "gopls" }
require("mason-lspconfig").setup({
    ensure_installed = servers,
    automatic_enable = servers,
})

vim.keymap.set("n", "<leader>lsp", function()
    local enable = not vim.iter(servers):any(vim.lsp.is_enabled)
    vim.lsp.enable(servers, enable)
    vim.notify(enable and "LSP ON" or "LSP OFF")
end, { desc = "Включить или выключить LSP для всех языков" })

vim.api.nvim_create_autocmd("LspAttach", {
    desc = "Удобные клавиши LSP",
    callback = function(event)
        local function lsp_map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        lsp_map("n", "gd", telescope.lsp_definitions, "к определению")
        lsp_map("n", "<leader>ls", telescope.lsp_dynamic_workspace_symbols, "символы проекта")
        lsp_map("n", "<leader>lf", function()
            vim.lsp.buf.format({ async = true })
        end, "форматировать")

        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(false, { bufnr = event.buf })
            lsp_map("n", "<leader>lh", function()
                local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf })
                vim.lsp.inlay_hint.enable(not enabled, { bufnr = event.buf })
            end, "подсказки типов")
        end
    end,
})
