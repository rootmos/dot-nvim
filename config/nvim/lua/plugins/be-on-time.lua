local plugin = {
    url = "https://git.sr.ht/~rootmos/be-on-time",
    config = function(plugin)
        vim.opt.rtp:append(plugin.dir .. "/nvim")
    end,
    lazy = false, -- in order to detect the filetype
}

if DOT_NVIM_DEV_MODE then
    plugin.dir = os.getenv("HOME_GIT_DIR") .. "/be-on-time"
    plugin.dev = true
end

return { plugin }
