local function config()
    local ls = require("luasnip")

    keymap({"i"}, "<C-T>", function() ls.expand() end, {silent = true})
    keymap({"i", "s"}, "<C-L>", function() ls.jump(1) end, {silent = true})
    keymap({"i", "s"}, "<C-H>", function() ls.jump(-1) end, {silent = true})

    keymap({"i", "s"}, "<C-E>", function()
        if ls.choice_active() then
            ls.change_choice(1)
        end
    end, {silent = true})

    keymap("v", "<Tab>", ls.cut_keys)

    require("luasnip.loaders.from_lua").lazy_load({
        paths = os.getenv("DOT_NVIM_SNIPPETS"),
    })

    function resolve_snippet(name)
        local ft = vim.bo.filetype
        for _, s in ipairs(ls.get_snippets(ft)) do
            if s.name == name then
                return s
            end
        end
        error(string.format("unable to resolve snippet (%s): %s", ft, name))
    end

    function snippet(name)
        return function()
            ls.snip_expand(resolve_snippet(name))
        end
    end
end

return {
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        config = config,
    },
}
