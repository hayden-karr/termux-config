vim.pack.add({
    { src = "https://github.com/akinsho/bufferline.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
})

-- Get colors from colorscheme
local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
local cursorline = vim.api.nvim_get_hl(0, { name = "CursorLine" })
local bg_selected = normal.bg and string.format("#%06x", normal.bg)
local bg_normal = cursorline.bg and string.format("#%06x", cursorline.bg)

-- Build highlights dynamically
local highlights = {
    fill = { bg = bg_normal },
    background = { bg = bg_normal },
    buffer_visible = { bg = bg_normal },
    buffer_selected = { bg = bg_selected, bold = true, italic = false },
    separator = { fg = bg_normal, bg = bg_normal },
    separator_visible = { fg = bg_normal, bg = bg_normal },
    separator_selected = { fg = bg_normal, bg = bg_selected },
    tab = { bg = bg_normal },
    tab_selected = { bg = bg_selected, bold = true },
    tab_separator = { fg = bg_normal, bg = bg_normal },
    tab_separator_selected = { fg = bg_normal, bg = bg_selected },
    trunc_marker = { bg = bg_normal },
    indicator_visible = { bg = bg_normal },
    indicator_selected = { bg = bg_normal },
    offset_separator = { bg = bg_normal },
    pick = { bg = bg_normal },
}

-- Types that have all three variants: base, _visible, _selected
local diagnostic_types = { "error", "warning", "info", "hint" }
local base_types = { "error", "warning", "info", "hint", "diagnostic", "modified", "duplicate" }

for _, type in ipairs(base_types) do
    highlights[type] = { bg = bg_normal }
    highlights[type .. "_visible"] = { bg = bg_normal }
    highlights[type .. "_selected"] = { bg = bg_selected, bold = true, italic = false }

    if vim.tbl_contains(diagnostic_types, type) then
        highlights[type .. "_diagnostic"] = { bg = bg_normal }
        highlights[type .. "_diagnostic_visible"] = { bg = bg_normal }
        highlights[type .. "_diagnostic_selected"] = { bg = bg_selected }
    end
end
require("bufferline").setup({
    options = {
        separator_style = "slope",
        always_show_bufferline = false,
        show_close_icon = false,
        show_buffer_close_icons = false,
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
            local s = ""
            for e, n in pairs(diagnostics_dict) do
                local sym = e == "error" and " "
                    or (e == "warning" and " " or (e == "info" and " " or (e == "hint" and " " or "")))
                if sym ~= "" then
                    s = s .. " " .. sym .. n
                end
            end
            return s
        end,
    },
    highlights = highlights,
})
