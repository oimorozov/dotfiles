local opt = vim.opt
local map = vim.keymap.set

vim.g.mapleader = " "
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")

-- отступы
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.shiftround = true

-- файлы
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.fileencodings = { "utf-8", "ucs-bom", "cp1251", "koi8-r", "latin1" }
opt.autoread = true
opt.hidden = true
opt.confirm = true
opt.undofile = true
opt.undolevels = 10000
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.clipboard = "unnamedplus"
opt.mouse = "a"

-- поиск
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true
opt.wrapscan = true
opt.inccommand = "split"

local macos_headers = "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include"
if vim.fn.isdirectory(macos_headers) == 1 then
    opt.path:append(macos_headers)
end

-- редактор
opt.guicursor = "a:block,i:ver25"
opt.cursorline = true
opt.cursorlineopt = "number"
opt.number = true 
opt.relativenumber = false
opt.signcolumn = "yes"
opt.termguicolors = true
opt.fillchars:append({ eob = " " })
opt.scrolloff = 4
opt.wrap = true 
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
opt.splitbelow = true
opt.splitright = true
opt.showmode = false
opt.laststatus = 3
opt.completeopt = { "menu", "menuone", "noselect" }
opt.updatetime = 200
opt.winborder = "rounded"
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Выйти в n в терминале" })

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Убрать подсветку поиска" })
