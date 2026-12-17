local utils = require("utils")

vim.opt.modeline = true
vim.opt.ruler = true
vim.opt.number = true
vim.opt.showcmd = true
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.showmatch = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.colorcolumn = "+1"
vim.opt.signcolumn = "number"

vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "~" }

vim.g.mapleader = ","
vim.g.maplocalleader = ";"

function keymap(mode, key, f, opts)
    local O = {}
    if not IN_MAIN then
        O.buf = 0
    end
    local o = utils.merge(O, opts)

    vim.keymap.set(mode, key, f, o)
end

function map_leader(mode, key, f, opts)
    keymap(mode, "<leader>" .. key, f, opts)
    if key:match("^%u") then
        keymap(mode, "<localleader>" .. key, f, opts)
    end
end

keymap("i", "hh", "<Esc>", { noremap = true })
keymap("i", "uu", "<Esc>:w<CR>", { noremap = true })
keymap("i", "ii", "<Esc>:wall<CR>", { noremap = true })
keymap("n", "q", "<NOP>", { noremap = true })
keymap("n", "Q", "<NOP>", { noremap = true })

keymap("n", "<F8>", ":wall<CR>", { noremap = true })
keymap("i", "<F8>", "<Esc>:wall<CR>", { noremap = true })
keymap("n", "<C-F8>", ":wall<CR>:qall<CR>", { noremap = true })
keymap("i", "<C-F8>", "<Esc>:wall<CR>:qall<CR>", { noremap = true })
keymap("n", "<S-F8>", ":wall<CR>:qall<CR>", { noremap = true })
keymap("i", "<S-F8>", "<Esc>:wall<CR>:qall<CR>", { noremap = true })

map_leader("n", "z", function() vim.cmd(':%s/\\s\\+$//ce') end)

function resetTabs(t)
    local t = t or 4
    if not IN_MAIN then
        vim.print("resetting tabs: " .. t)
    end
    vim.opt.tabstop = t
    vim.opt.softtabstop = t
    vim.opt.shiftwidth = t
end
resetTabs()
map_leader("n", "<Tab>", resetTabs)

me = require("me")

require("preserve_env")
require("config.lazy")
require("filetypes")
require("K")
require("providers")

do
    local clipboard = require("clipboard")
    map_leader("n", "y", function() clipboard.yank(1) end)
    map_leader("n", "Y", function() clipboard.yank(2) end)
    map_leader("v", "y", '"' .. clipboard.reg .. 'y') -- TODO what's the lua equivalent?
    map_leader({"n", "i"}, "p", function() clipboard.paste {} end)
    map_leader({"n", "i"}, "P", function() clipboard.paste { before = true } end)
end

do
    local R = require("randomizer")
    keymap({"n", "v"}, "zz", R.line)
end

-- https://stackoverflow.com/a/19620009
keymap("n", "Q", ":b#|bd#<CR>")

function fileFinder()
    require("telescope.builtin").git_files()
end
