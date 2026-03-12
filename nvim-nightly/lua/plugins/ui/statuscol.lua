vim.pack.add({ { src = "https://github.com/luukvbaal/statuscol.nvim" } })

local builtin = require("statuscol.builtin")

-- Custom function to display marks
local function get_mark(args)
    local marks = vim.fn.getmarklist(args.buf)
    vim.list_extend(marks, vim.fn.getmarklist()) -- add global marks

    for _, mark in ipairs(marks) do
        if mark.pos[1] == args.buf and mark.pos[2] == args.lnum then
            local m = mark.mark:match("[a-zA-Z]")
            if m then
                return "%#DiagnosticHint#" .. m .. "%*"
            end
        end
    end
    return " "
end

require("statuscol").setup({
    relculright = true,
    setopt = true,
    segments = {
        -- Git
        {
            sign = {
                namespace = { "gitsign" },
                maxwidth = 1,
                colwidth = 1,
            },
            click = "v:lua.ScSa",
        },
        -- Marks (custom function!)
        {
            text = { get_mark, " " },
        },
        -- Diagnostics
        {
            sign = {
                namespace = { "diagnostic" },
                maxwidth = 1,
                colwidth = 1,
            },
            click = "v:lua.ScSa",
        },
        -- Line numbers
        {
            text = { builtin.lnumfunc, " " },
            click = "v:lua.ScLa",
        },
        -- Folds
        {
            text = { builtin.foldfunc, " " },
            click = "v:lua.ScFa",
        },
    },
})
