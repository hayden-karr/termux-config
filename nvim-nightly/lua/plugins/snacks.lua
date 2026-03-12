vim.pack.add({
    { src = "https://github.com/folke/snacks.nvim" },
})

require("snacks").setup({
    bigfile = { enabled = true },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    toggle = { enabled = true },
    gitbrowse = { enabled = true },
    dim = { enabled = true },
    zen = { enabled = true },
    scratch = { enabled = true },
    picker = { enabled = true },

    -- Statuscolumn
    statuscolumn = {
        enabled = false,
        left = { "mark", "sign" }, -- left side shows marks and signs
        right = { "fold", "git" }, -- right side shows fold and git
        folds = {
            open = true, -- show open fold indicators
            git_hl = false,
        },
    },

    -- Animate
    animate = {
        enabled = true,
        cursor = { enabled = true },
    },

    -- Notifier
    notifier = {
        enabled = true,
        -- style = "minimal",
        timeout = 3000,
    },

    -- Image
    image = {
        enabled = true,
        doc = {
            inline = true,
        },
    },

    -- Lazygit
    lazygit = { enabled = true },

    -- Input
    input = {
        enabled = true,
        icon = " ",
        icon_hl = "SnacksInputIcon",
        prompt_hl = "SnacksInputPrompt",
        expand = true,
    },

    -- Indent
    indent = {
        enabled = false,
        -- only_scope = false,
        -- only_current = false,
    },

    --[[
	-- Terminal Configuration
	terminal = {
		enabled = true,
		win = {
			position = "float",
			border = "rounded",
			backdrop = false,
			wo = {
				winblend = 0,
				winhighlight = "Normal:NONE,Floatborder:Floatborder",
			},
		},
	},
  --]]

    -- Dashboard Configuration
    dashboard = {
        enabled = true,
        preset = {
            header = [[
					███████╗ ██████╗ ██╗   ██╗██████╗
					██╔════╝██╔═══██╗██║   ██║██╔══██╗
					███████╗██║   ██║██║   ██║██████╔╝
					╚════██║██║   ██║██║   ██║██╔═══╝
					███████║╚██████╔╝╚██████╔╝██║
					╚══════╝ ╚═════╝  ╚═════╝ ╚═╝
					]],
            keys = {
                { icon = "", key = "f", desc = "Find File", action = ":lua Snacks.picker.files()" },
                { icon = "", key = "n", desc = "New File", action = ":ene | startinsert" },
                { icon = "", key = "g", desc = "Find Text", action = ":lua Snacks.picker.grep()" },
                { icon = "", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
                { icon = "", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
                {
                    icon = "",
                    key = "c",
                    desc = "Config",
                    action = ":lua Snacks.picker.files({cwd = vim.fn.stdpath('config')})",
                },
                { icon = "", key = "s", desc = "Restore Session", section = "session" },
                { icon = "", key = "q", desc = "Quit", action = ":qa" },
            },
        },
        width = 60,
        pane_gap = 16,
        sections = {
            { section = "header", align = "center" },
            { section = "keys", padding = 2, gap = 1 },
            { icon = "", title = "Recent Files" },
            { section = "recent_files", opts = { limit = 3 }, indent = 2, padding = 1 },
            { icon = "", title = "Projects" },
            { section = "projects", opts = { limit = 3 }, indent = 2, padding = 1 },
        },
    },

    -- Styling for the different snacks things
    styles = {
        notification = {
            wo = { wrap = true },
            border = "rounded",
        },
        lazygit = {
            backdrop = 95,
            height = 0.9,
            width = 0.9,
            border = "rounded",
        },
        terminal = {
            backdrop = 95,
            height = 0.8,
            width = 0.8,
            border = "rounded",
        },
    },
})
