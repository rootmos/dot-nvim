local indent = "    "

local function mk_list(typ)
    return s("\\" .. typ, {
        t{"\\begin{" .. typ .. "}", ""},
        t{indent .. "\\item "}, i(1), t{"", ""},
        t{"\\end{" .. typ .. "}"},
    })
end

return {
    s("\\documentclass", {
        t{"\\documentclass{rootmos}", ""},
        t{"", ""},
        t{"\\begin{document}", ""},
        i(1), t{"", ""},
        t{"\\end{document}"},
    }),
    s("\\begin", {
        t{"\\begin{"}, i(1), t{"}", ""},
        t{indent}, i(2), t{"", ""},
        t{"\\end{"}, rep(1), t{"}"},
    }),
    mk_list("itemize"),
    mk_list("enumerate"),
    mk_list("seriate"),
    s("\\listate", {
        t{"\\begin{"}, c(1, {
            t{"itemize"},
            t{"enumerate"},
            t{"seriate"},
            i(1),
        }), t{"}", ""},
        t{indent .. "\\item "}, i(2), t{"", ""},
        t{"\\end{"}, rep(1), t{"}"},
    }),
}
