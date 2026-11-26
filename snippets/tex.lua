local indent = "    "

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
    s("\\itemize", {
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
