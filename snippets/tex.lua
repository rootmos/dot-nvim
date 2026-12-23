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

    local function key(I)
        return i(I, "key")
    end

    for _, typ in ipairs({ "pc", "ac", "yc", "tc", "tcs" }) do
        add("\\" .. typ, fmta("\\<><>{<>}", { typ, note(1), key(2) }))
    end

    for _, typ in ipairs({ "pcin", "tcin", "tcsin" }) do
        add("\\" .. typ, fmta("\\<><>{<>}<>{<>}", { typ, note(1), key(2), note(3), key(4) }))
    end

    for _, typ in ipairs({ "bq", "tq" }) do
        add("\\" .. typ, fmta("\\<><>{<>}{<>}", { typ, note(1), key(2), i(0) }))
    end

    for _, typ in ipairs({ "bqin", "tqin" }) do
        add("\\" .. typ, fmta("\\<><>{<>}<>{<>}{<>}", { typ, note(1), key(2), note(3), key(4), i(0) }))
    end
end

return snippets
