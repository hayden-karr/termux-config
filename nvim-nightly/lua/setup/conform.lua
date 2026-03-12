vim.pack.add({ { src = "https://github.com/stevearc/conform.nvim" } })

require("conform").setup({
    formatters_by_ft = {
        python = { "ruff_format", "ruff_fix", "ruff_organize_imports" },
        rust = { "rustfmt", "dx_fmt" },
        lua = { "stylua" },
        ["*"] = { "trim_whitespace" },
    },
    format_on_save = {
        timeout_ms = 1000,
        lsp_fallback = true,
    },

    formatters = {
        stylua = {
            prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
        },
        ruff_organize_imports = {
            args = { "check", "--select", "I", "--fix", "--stdin-filename", "$FILENAME", "-" },
        },

        dx_fmt = {
            command = "dx",
            args = { "fmt", "--file", "$FILENAME" },
            stdin = false,
        },
    },
})
