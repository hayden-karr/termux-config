-- Install DAP plugins
vim.pack.add({
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/rcarriga/nvim-dap-ui" },
	{ src = "https://github.com/theHamsta/nvim-dap-virtual-text" },
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
})

-- ============================================================================
-- DAP CONFIGURATION
-- ============================================================================

local dap = require("dap")
local dapui = require("dapui")

-- ============================================================================
-- DAP UI
-- ============================================================================

dapui.setup({
	icons = {
		collapsed = "",
		current_frame = "",
		expanded = "",
	},
	layouts = {
		{
			elements = {
				{ id = "scopes", size = 0.25 },
				{ id = "breakpoints", size = 0.25 },
				{ id = "stacks", size = 0.25 },
				{ id = "watches", size = 0.25 },
			},
			position = "left",
			size = 40,
		},
		{
			elements = {
				{ id = "repl", size = 0.5 },
				{ id = "console", size = 0.5 },
			},
			position = "bottom",
			size = 10,
		},
	},
})

-- ============================================================================
-- DAP VIRTUAL TEXT SETUP
-- ============================================================================

require("nvim-dap-virtual-text").setup({
	virt_text_pos = "inline",
})

-- ============================================================================
-- DAP AUTO COMMANDS AND UI INTEGRATION
-- ============================================================================

-- Automatically open and close DAP UI
dap.listeners.after.event_initialized["dapui_config"] = function()
	dapui.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
	dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
	dapui.close()
end

-- ============================================================================
-- DAP SIGNS
-- ============================================================================

local sign = vim.fn.sign_define

sign("DapBreakpoint", { text = "", texthl = "DapBreakpoint" })
sign("DapBreakpointCondition", { text = "", texthl = "DapBreakpointCondition" })
sign("DapLogPoint", { text = "", texthl = "DapLogPoint" })
sign("DapStopped", { text = "", texthl = "DapStopped", linehl = "DapStoppedLine" })
sign("DapBreakpointRejected", { text = "", texthl = "DapBreakpointRejected" })
