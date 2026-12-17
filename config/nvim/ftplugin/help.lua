keymap("n", "<CR>", "<C-]>")

-- HACK
vim.schedule(function()
    vim.bo.textwidth = 0
end)
