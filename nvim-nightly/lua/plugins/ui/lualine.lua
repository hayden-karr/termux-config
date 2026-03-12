vim.pack.add({
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
})

local function current_function()
    local ok, ts_utils = pcall(require, "nvim-treesitter.ts_utils")
    if not ok then
        return ""
    end

    local current_node = ts_utils.get_node_at_cursor()
    if not current_node then
        return ""
    end

    while current_node do
        local node_type = current_node:type()
        if node_type:match("function") or node_type:match("method") or node_type == "function_item" then
            for child in current_node:iter_children() do
                if child:type() == "identifier" or child:type() == "name" then
                    local name = vim.treesitter.get_node_text(child, 0)
                    return name and (" " .. name) or ""
                end
            end
        end
        current_node = current_node:parent()
    end
    return ""
end

require("lualine").setup({
    options = {
        component_separators = { left = "", right = "" },
        disabled_filetypes = { "alpha", "neo-tree", "snacks_dashboard" },
        section_separators = { left = "", right = "" },
        ignore_focus = { "trouble" },
        globalstatus = true,
    },
    sections = {
        lualine_a = {
            {
                "mode",
                fmt = function(str)
                    return str:sub(1, 3):upper()
                end,
            },
        },
        lualine_b = {
            "branch",
            "diff",
        },
        lualine_c = {
            { "filename", path = 3 },
            "filetype",
            {
                function()
                    local func = current_function()
                    return func ~= "" and "󰊕" .. func or ""
                end,
                color = function()
                    local hl = vim.api.nvim_get_hl(0, { name = "Function", link = false })
                    return { fg = string.format("#%06x", hl.fg) }
                end,
            },
        },
        lualine_x = {
            {
                "diagnostics",
                -- symbols = { error = 'E', warn = 'W', info = 'I', hint = 'H' },
                symbols = { error = " ", warn = " ", info = " ", hint = " " },
            },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
})
