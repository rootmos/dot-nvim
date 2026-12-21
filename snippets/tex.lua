local indent = "    "

local snippets = {}
local function add(s)
    table.insert(snippets, s)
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


add(s("\\documentclass", {
    t{"\\documentclass{rootmos}", ""},
    t{"", ""},
    t{"\\begin{document}", ""},
    i(1), t{"", ""},
    t{"\\end{document}"},
}))

add(s("\\begin", {
    t{"\\begin{"}, i(1), t{"}", ""},
    --t{indent}, d(2, vs), t{"", ""},
    d(2, vs), t{"", ""},
    t{"\\end{"}, rep(1), t{"}"},
}))

add(s("\\listate", {
    t{"\\begin{"}, c(1, {
        t{"itemize"},
        t{"enumerate"},
        t{"seriate"},
        i(1),
    }), t{"}", ""},
    t{indent .. "\\item "}, d(2, vs), t{"", ""},
    t{"\\end{"}, rep(1), t{"}"},
}))

for _, typ in ipairs({ "itemize", "enumerate", "seriate" }) do
    add(s("\\" .. typ, {
        t{"\\begin{" .. typ .. "}", ""},
        t{indent .. "\\item "}, d(1, vs), t{"", ""},
        t{"\\end{" .. typ .. "}"},
    }))
end

for _, typ in ipairs({
    "nb", "ul", "hl", "st",
    "emph", "textbf", "q", "qo",
    "todo", "todoi",
}) do
    add(s("\\" .. typ, fmta("\\<>{<>}", { typ, d(1, vs), })))
end

return snippets
