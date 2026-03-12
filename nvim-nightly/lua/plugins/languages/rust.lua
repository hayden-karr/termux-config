-- Rustaceanvim
vim.pack.add({
    { src = "https://github.com/mrcjkb/rustaceanvim" },
    { src = "https://github.com/saecki/crates.nvim" },
})

-- Configuration
vim.g.rustaceanvim = {
    -- Plugin configuration
    tools = {
        -- Automatically set inlay hints (type hints)
        inlay_hints = {
            auto = true,
            show_parameter_hints = true,
            parameter_hints_prefix = "<- ",
            other_hints_prefix = "=> ",
        },
    },

    -- LSP configuration
    server = {
        settings = {
            ["rust-analyzer"] = {
                checkOnSave = {
                    command = "clippy", -- Use clippy instead of check
                },
                cargo = {
                    allFeatures = true,
                },
                diagnostics = {
                    disabled = { "unlinked-file" },
                },
            },
        },
    },

    -- DAP configuration
    -- Requires: pkg install lldb
    dap = {
        adapter = {
            type = "executable",
            command = vim.fn.exepath("lldb-vscode") ~= "" and "lldb-vscode" or "lldb-dap",
            name = "lldb",
        },
    },
}

-- Crates
require("crates").setup({
    completion = {
        crates = {
            enabled = true,
        },
    },
    lsp = {
        enabled = true,
        actions = true,
        completion = true,
        hover = true,
    },

    --[[
  --popup = {
		autofocus = true,
		border = "rounded",
	},
  ]]
})
