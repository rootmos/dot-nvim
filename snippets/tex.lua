local indent = "    "

local snippets = {}
local function add(trig, def)
    table.insert(snippets, s(trig, def))
end

-- https://ejmastnak.com/tutorials/vim-latex/luasnip/#advanced-nodes
local function vs(args, parent)
    local raw = parent.snippet.env.LS_SELECT_DEDENT
    if #raw > 0 then
        return sn(nil, i(1, raw))
    else
        return sn(nil, i(1))
    end
end

add("\\documentclass", {
    t{"\\documentclass{rootmos}", ""},
    t{"", ""},
    t{"\\begin{document}", ""},
    i(0), t{"", ""},
    t"\\end{document}",
})

add("\\begin", {
    t"\\begin{", i(1), t{"}", ""},
    --t(indent), d(2, vs), i(0), t{"", ""},
    d(2, vs), i(0), t{"", ""},
    t"\\end{", rep(1), t"}",
})

add("\\listate", {
    t"\\begin{", c(1, {
        t"itemize",
        t"enumerate",
        t"seriate",
        i(1),
    }), t{"}", ""},
    t{indent,  "\\item "}, d(2, vs), i(0), t{"", ""},
    t"\\end{", rep(1), t"}",
})

for _, typ in ipairs({ "itemize", "enumerate", "seriate" }) do
    add("\\" .. typ, {
        t{"\\begin{" .. typ .. "}", ""},
        t{indent .. "\\item "}, d(1, vs), i(0), t{"", ""},
        t{"\\end{" .. typ .. "}"},
    })
end

for _, typ in ipairs({
    "nb", "ul", "hl", "st",
    "emph", "textbf", "q", "qo",
    "todo", "todoi",
}) do
    add("\\" .. typ, fmta("\\<>{<><>}", { typ, d(1, vs), i(0) }))
end

do
    local function note(I)
        return c(I, {
            t"",
            sn(nil, { t"[", i(1, "postnote"), t"]" }),
            sn(nil, { t"[", i(1, "prenote"), t"][", i(2, "postnote"), t"]", }),
        })
    end

    local keys = {}

    local function remember(node)
        local text = node:get_text()
        if #text ~= 1 then
            return
        end
        local k0 = text[1]
        local ks = { k0 }
        for _, k1 in ipairs(keys) do
            if k0 ~= k1 then
                table.insert(ks, k1)
            end
        end
        keys = ks
    end

    local function key(I)
        return d(I, function()
            local new = i(1, "key", {
                node_callbacks = { [events.leave] = remember },
            })
            if #keys == 0 then
                return sn(nil, new)
            else
                local cs = { new }
                for _, k in ipairs(keys) do
                    table.insert(cs, t(k))
                end
                return sn(nil, c(1, cs, {
                    node_callbacks = { [events.leave] = remember },
                }))
            end
        end
        )
    end

    for _, typ in ipairs({ "pc", "ac", "yc", "tc", "tcs" }) do
        add("\\" .. typ, fmta("\\<><>{<>}<>", { typ, note(2), key(1), i(0) }))
    end

    for _, typ in ipairs({ "pcin", "tcin", "tcsin" }) do
        add("\\" .. typ, fmta("\\<><>{<>}<>{<>}", { typ, note(2), key(1), note(4), key(3) }))
    end

    for _, typ in ipairs({ "bq", "tq" }) do
        add("\\" .. typ, fmta("\\<><>{<>}{<>}", { typ, note(2), key(1), i(0) }))
    end

    for _, typ in ipairs({ "bqin", "tqin" }) do
        add("\\" .. typ, fmta("\\<><>{<>}<>{<>}{<>}", { typ, note(2), key(1), note(4), key(3), i(0) }))
    end

    local function maybe(I, text)
        return c(I, {
            t"",
            t(text),
        })
    end

    add("\\skeleton", fmta("\\skeleton<>{<>}{<>}[<>][<>]", { maybe(5, "[book]"), key(1), i(2), i(3), i(4) }))
end


return snippets
