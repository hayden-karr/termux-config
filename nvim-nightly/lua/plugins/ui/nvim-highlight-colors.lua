vim.pack.add({ { src = "https://github.com/brenoprata10/nvim-highlight-colors" } })

require("nvim-highlight-colors").setup({
    render = "virtual",
    enable_named_colors = true,
    enable_tailwind = true,
})
