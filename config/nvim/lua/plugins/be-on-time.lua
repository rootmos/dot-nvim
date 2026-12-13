return {
    {
        url = "https://git.sr.ht/~rootmos/be-on-time",
        config = function(plugin)
            vim.opt.rtp:append(plugin.dir .. "/nvim")
        end,
        lazy = false,
        --dir = os.getenv("HOME_GIT_DIR") .. "/be-on-time",
        --dev = true,
    }
}
