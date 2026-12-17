local ht = require("haskell-tools")

keymap("n", "<space>h", ht.hoogle.hoogle_signature)

local hoogle = require("telescope").load_extension("hoogle")
keymap("n", "<space>H", hoogle.hoogle)
