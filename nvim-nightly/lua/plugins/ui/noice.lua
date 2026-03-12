vim.pack.add({
    { src = "https://github.com/folke/noice.nvim" },
    { src = "https://github.com/rcarriga/nvim-notify" },
    { src = "https://github.com/MunifTanjim/nui.nvim" },
})

require("noice").setup({
    presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
    },
    routes = {
        {
            filter = {
                event = "msg_show",
                any = {
                    { find = "%d+L, %d+B" },
                    { find = "; after #%d+" },
                    { find = "; before #%d+" },
                },
            },
            view = "mini",
        },
    },
})
