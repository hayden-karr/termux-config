vim.pack.add({
    { src = "https://github.com/saghen/blink.cmp" },
    { src = "https://github.com/saghen/blink.compat" },
})

require("blink.cmp").setup({
    keymap = {
        -- Smart Tab: completion when menu open, snippet jump when in snippet, fallback otherwise
        ["<Tab>"] = {
            function(cmp)
                if cmp.snippet_active() then
                    return cmp.snippet_forward()
                else
                    return cmp.select_next()
                end
            end,
            "fallback",
        },
        ["<S-Tab>"] = {
            function(cmp)
                if cmp.snippet_active() then
                    return cmp.snippet_backward()
                else
                    return cmp.select_prev()
                end
            end,
            "fallback",
        },
        ["<C-y>"] = { "select_and_accept" },
        ["<C-e>"] = { "hide" },
        ["<C-space>"] = { "show" },
    },

    sources = {
        default = { "lsp", "path", "snippets", "buffer", "crates" },
        providers = {
            crates = { name = "crates", module = "blink.compat.source" },
        },
    },

    snippets = {
        preset = "luasnip",
        expand = function(snippet)
            require("luasnip").lsp_expand(snippet)
        end,
        active = function(filter)
            return require("luasnip").in_snippet()
        end,
        jump = function(direction)
            require("luasnip").jump(direction)
        end,
    },

    completion = {
        accept = { auto_brackets = { enabled = true } },
        menu = {
            winhighlight = "Normal:Normal,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
        },
        documentation = { auto_show = true, window = { border = "rounded" } },
    },

    fuzzy = {
        implementation = "lua",
    },
})
