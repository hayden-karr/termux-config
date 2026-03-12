vim.pack.add({
    { src = "https://github.com/folke/which-key.nvim" },
})

require("which-key").setup({
    preset = "helix",
    win = {
        border = "rounded",
    },
})

vim.api.nvim_set_hl(0, "WhichKey", { bg = "NONE" })
vim.api.nvim_set_hl(0, "WhichKeyFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "WhichKeyGroup", { bg = "NONE" })
vim.api.nvim_set_hl(0, "WhichKeySeparator", { bg = "NONE" })
vim.api.nvim_set_hl(0, "WhichKeyDesc", { bg = "NONE" })
vim.api.nvim_set_hl(0, "WhichKeyValue", { bg = "NONE" })

-- For floating windows in general
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
