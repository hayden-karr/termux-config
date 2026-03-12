vim.pack.add({ { src = "https://github.com/hayden-karr/TinyBuffMan.nvim" } })

require("tbm").setup({
    icons = {
        hint = " ",
    },
})

vim.keymap.set("n", "<leader>be", '<cmd>lua require("tbm.ui").toggle()<CR>', { desc = "Toggle TBM" })
