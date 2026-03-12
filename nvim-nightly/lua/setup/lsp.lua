-- Install LSP plugins
vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- ============================================================================
-- LSP CONFIGURATION
-- ============================================================================

-- Get LSP servers from tools config
local tools = require("setup.tools")

-- Enable LSP servers (including system-installed ones)
local all_lsp_servers = vim.list_extend(vim.deepcopy(tools.lsp_servers), {
    -- system-installed lsp

    -- Typst
    "tinymist",
})

vim.lsp.enable(all_lsp_servers)

vim.lsp.config["pyright"] = {
    settings = {
        python = {
            pythonPath = ".venv/bin/python",
            analysis = {
                typeCheckingMode = "basic",
                inlayHints = {
                    variableTypes = true,
                    functionReturnTypes = true,
                },
            },
        },
    },
}

vim.lsp.config["tinymist"] = {
    settings = {
        exportPdf = "never",
    },
}

vim.lsp.config["lua_ls"] = {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
        },
    },
}

-- Enable inlay hints for specific languages with proper timing
-- DISABLED: Use <leader>th to toggle inlay hints manually
--[[
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local bufnr = args.buf

        if
            client
            and client.name
            and vim.tbl_contains({ --"rust_analyzer",
                "zls",
                "pyright",
            }, client.name)
        then
            -- Use defer_fn to wait for LSP to be fully ready
            vim.defer_fn(function()
                vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end, 500)
        end
    end,
})
--]]

-- Only update inlay hints when cursor is idle (CursorHold)
local inlay_hint_group = vim.api.nvim_create_augroup("InlayHintRefresh", { clear = true })

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
    group = inlay_hint_group,
    callback = function()
        local bufnr = vim.api.nvim_get_current_buf()
        if vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }) then
            -- Force refresh by toggling off and on
            vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end
    end,
})

vim.lsp.handlers["$/progress"] = function() end
