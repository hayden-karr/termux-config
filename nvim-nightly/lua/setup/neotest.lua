-- Install neotest and adapters
vim.pack.add({
    { src = "https://github.com/nvim-neotest/neotest" },
    { src = "https://github.com/nvim-neotest/nvim-nio" },
    { src = "https://github.com/nvim-neotest/neotest-python" },
    { src = "https://github.com/rouge8/neotest-rust" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
})

-- ============================================================================
-- NEOTEST CONFIGURATION
-- ============================================================================

require("neotest").setup({
    adapters = {
        -- Python testing
        require("neotest-python")({
            dap = { justMyCode = false },
            args = { "--log-level", "DEBUG" },
            runner = "pytest", -- or "unittest"
        }),

        -- Rust testing
        require("neotest-rust")({
            args = { "--no-capture" },
            dap_adapter = "codelldb", -- Uses your existing DAP setup
        }),

    },

    -- UI configuration
    discovery = {
        enabled = true,
        concurrent = 1,
    },

    running = {
        concurrent = true,
    },

    summary = {
        enabled = true,
        expand_errors = true,
        follow = true,
        mappings = {
            expand = { "<CR>", "<2-LeftMouse>" },
            expand_all = "e",
            output = "o",
            short = "O",
            attach = "a",
            jumpto = "i",
            stop = "u",
            run = "r",
            debug = "d",
            mark = "m",
            run_marked = "R",
            debug_marked = "D",
            clear_marked = "M",
            target = "t",
            clear_target = "T",
            next_failed = "J",
            prev_failed = "K",
            watch = "w",
        },
    },

    output = {
        enabled = true,
        open_on_run = "short",
    },

    quickfix = {
        enabled = true,
        open = false,
    },

    status = {
        enabled = true,
        virtual_text = true,
        signs = true,
    },

    strategies = {
        integrated = {
            height = 40,
            width = 120,
        },
    },
})
