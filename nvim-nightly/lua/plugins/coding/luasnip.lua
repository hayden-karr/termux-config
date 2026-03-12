vim.pack.add({
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
})

local ls = require("luasnip")

-- Setup
ls.config.setup({
    update_events = "TextChanged,TextChangedI",
    enable_autosnippets = true,
})

-- Load friendly-snippets
require("luasnip.loaders.from_vscode").lazy_load()

-- Auto-load custom snippets
local snippets_path = vim.fn.stdpath("config") .. "/lua/plugins/coding/snippets"

-- Simple recursive loader
local function load_snippets(dir)
    for name, type in vim.fs.dir(dir) do
        local path = dir .. "/" .. name
        if type == "directory" then
            local lang = name
            -- Look for .lua files in this language directory
            for file_name, file_type in vim.fs.dir(path) do
                if file_type == "file" and file_name:match("%.lua$") then
                    local ok, snippets = pcall(dofile, path .. "/" .. file_name)
                    if ok and snippets then
                        ls.add_snippets(lang, snippets)
                    end
                end
            end
        end
    end
end

if vim.fn.isdirectory(snippets_path) == 1 then
    load_snippets(snippets_path)
end
