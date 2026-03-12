vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.indentscope" },
    { src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
})

-- Grey indent guides for all levels
require("ibl").setup({
    indent = {
        char = "│",
    },
    scope = { enabled = false }, -- let mini.indentscope handle this
    exclude = {
        filetypes = { "markdown" },
    },
})

-- Highlighted current scope
require("mini.indentscope").setup({
    symbol = "│",
    options = { try_as_border = true },
    draw = { animation = require("mini.indentscope").gen_animation.none() },
})

-- Orange highlight for current scope
vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { link = "Special" })

-- Disable for specific filetypes and dashboard events
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "snacks_dashboard", "snacks_terminal", "toggleterm", "dashboard", "markdown" },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

vim.api.nvim_create_autocmd("User", {
    pattern = { "SnacksDashboardOpened" },
    callback = function(data)
        vim.b[data.buf].miniindentscope_disable = true
    end,
})
