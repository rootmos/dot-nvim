local plugin = {
    "rootmos/twitch-cli",
    config = function(plugin)
        vim.opt.rtp:append(plugin.dir .. "/browse/nvim")
    end,
    lazy = false, -- in order to detect the filetype
}

if DOT_NVIM_DEV_MODE then
    plugin.dir = os.getenv("HOME_GIT_DIR") .. "/twitch-cli"
    plugin.dev = true
end

return { plugin }
