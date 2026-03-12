-- Tools expected to be installed globally via pkg/pip/cargo
--
-- Termux install commands:
--   pkg install rust rust-analyzer python pyright ruff stylua
--   pkg install tinymist  (or build from source)
--   pip install debugpy
--   cargo install codelldb  (or install via pkg if available)

-- LSP servers enabled via vim.lsp.enable (must be on PATH)
local lsp_servers = {
    "lua_ls",
    "pyright",
    -- rust_analyzer is managed by rustaceanvim
    -- tinymist is system-installed
}

-- Export for use in lsp.lua
return {
    lsp_servers = lsp_servers,
}
