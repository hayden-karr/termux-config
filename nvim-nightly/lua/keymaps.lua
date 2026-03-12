-- Map to make writing keybinds easier
local map = vim.keymap.set

-- ========================================
-- BASIC VIM MOVEMENTS & NAVIGATION
-- ========================================

-- better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- ========================================
-- TEXT MANIPULATION
-- ========================================

-- Move Lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Add undo break-points
map("i", ",", ",<c-g>u")
map("i", ".", ".<c-g>u")
map("i", ";", ";<c-g>u")

-- ========================================
-- BLACK HOLE REGISTRY FOR COPY PASTING ETC
-- ========================================

-- Visual mode: paste without yanking the replaced text
map("x", "p", '"_dP')

-- Delete and change to black hole register
map({ "n", "x" }, "d", '"_d')
map({ "n", "x" }, "c", '"_c')
map("n", "D", '"_D')
map("n", "C", '"_C')

-- Delete to black hole register (these won't affect your clipboard)
--map({ "n", "x" }, "<leader>d", '"_d')
--map("n", "<leader>D", '"_D')

-- Change without yanking
--map({ "n", "x" }, "<leader>c", '"_c')
--map("n", "<leader>C", '"_C')

-- ========================================
-- BUFFER NAVIGATION (Basic)
-- ========================================

-- Basic buffer navigation (Snacks handles advanced buffer management)
-- map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
-- map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
-- map("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
-- map("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })

-- ========================================
-- SEARCH & NAVIGATION
-- ========================================

-- Clear search on escape
map({ "i", "n", "s" }, "<esc>", function()
    vim.cmd("noh")
    return "<esc>"
end, { expr = true, desc = "Escape and Clear hlsearch" })

-- Clear search, diff update and redraw
map(
    "n",
    "<leader>ur",
    "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>",
    { desc = "Redraw / Clear hlsearch / Diff Update" }
)

-- Better search behavior
map("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
map("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- ========================================
-- FILE OPERATIONS
-- ========================================

-- save file
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- new file
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- ========================================
-- QUICKFIX & LOCATION LIST
-- ========================================

-- quickfix
map("n", "<leader>xq", function()
    if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
        vim.cmd.cclose()
    else
        vim.cmd.copen()
    end
end, { desc = "Quickfix List" })

map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- ========================================
-- FORMATTING & LSP
-- ========================================

-- formatting
map({ "n", "v" }, "<leader>cf", function()
    -- Use conform.nvim if available, otherwise fallback to LSP
    if pcall(require, "conform") then
        require("conform").format({ async = true })
    else
        vim.lsp.buf.format({ async = true })
    end
end, { desc = "Format" })

-- toggle inlay hints
map("n", "<leader>th", function()
    local bufnr = 0 -- current buffer
    local current_state = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
    vim.lsp.inlay_hint.enable(not current_state, { bufnr = bufnr })
end, { desc = "Toggle Inlay Hints" })

-- diagnostic navigation
local diagnostic_goto = function(next, severity)
    local count = next and 1 or -1
    severity = severity and vim.diagnostic.severity[severity] or nil
    return function()
        vim.diagnostic.jump({ count = count, severity = severity })
    end
end

map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })

-- ========================================
-- FORMAT BUFFER FROM LSP
-- ========================================

--map("n", "<leader>lf", vim.lsp.buf.format)

-- ========================================
-- COMMENTING
-- ========================================

-- commenting (requires Comment.nvim or similar)
map("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
map("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- ========================================
-- BASIC WINDOW & TAB MANAGEMENT
-- ========================================

-- quit
--map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })

map("n", "<M-q>", "<cmd>qa<cr>", { desc = "Quit All" })

-- highlights under cursor
map("n", "<leader>ui", vim.show_pos, { desc = "Inspect Pos" })
map("n", "<leader>uI", function()
    vim.treesitter.inspect_tree()
    vim.api.nvim_input("I")
end, { desc = "Inspect Tree" })

-- windows
map("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })
map("n", "<leader>wd", "<C-W>c", { desc = "Delete Window", remap = true })

-- tabs
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- ========================================
-- VIMILLUMINATE
-- ========================================
map("n", "]]", function()
    require("illuminate").goto_next_reference()
end, { desc = "Next Reference" })

map("n", "[[", function()
    require("illuminate").goto_prev_reference()
end, { desc = "Prev Reference" })

map("n", "<leader>ui", function()
    require("illuminate").toggle()
end, { desc = "Toggle Illuminate" })

-- ========================================
-- SNACKS
-- ========================================
map("n", "<leader><space>", function()
    Snacks.picker.smart()
end, { desc = "Smart Find Files" })

map("n", "<leader>,", function()
    Snacks.picker.buffers()
end, { desc = "Buffers" })

map("n", "<leader>/", function()
    Snacks.picker.grep()
end, { desc = "Grep" })

map("n", "<leader>:", function()
    Snacks.picker.command_history()
end, { desc = "Command History" })

map("n", "<leader>N", function()
    Snacks.picker.notifications()
end, { desc = "Notifications History" })

map("n", "<leader>fc", function()
    Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find config files" })

map("n", "<leader>ff", function()
    Snacks.picker.files()
end, { desc = "Find files" })

map("n", "<leader>fg", function()
    Snacks.picker.git_files()
end, { desc = "Find Git files" })

map("n", "<leader>fp", function()
    Snacks.picker.projects()
end, { desc = "Projects" })

map("n", "<leader>fr", function()
    Snacks.picker.recent()
end, { desc = "Recent" })

-- Git
--[[
map("n", "<leader>gg", function()
	Snacks.lazygit()
end, { desc = "Lazygit" })
]]

map("n", "<M-g>", function()
    Snacks.lazygit()
end, { desc = "Lazygit" })

map("n", "<leader>gb", function()
    Snacks.picker.git_branches()
end, { desc = "Git Branches" })

map("n", "<leader>gl", function()
    Snacks.picker.git_log()
end, { desc = "Git Log" })

map("n", "<leader>gL", function()
    Snacks.picker.git_log_line()
end, { desc = "Git Log Line" })

map("n", "<leader>gs", function()
    Snacks.picker.git_status()
end, { desc = "Git Status" })

map("n", "<leader>gS", function()
    Snacks.picker.git_stash()
end, { desc = "Git Stash" })

map("n", "<leader>gd", function()
    Snacks.picker.git_diff()
end, { desc = "Git Diff (Hunks)" })

map("n", "<leader>gf", function()
    Snacks.picker.git_log_file()
end, { desc = "Git Log File" })

map({ "n", "v" }, "<leader>gB", function()
    Snacks.gitbrowse()
end, { desc = "Git Browse" })

map("n", "<leader>lg", function()
    Snacks.lazygit.open()
end, { desc = "[L]azy[g]it" })

-- Search & Grep
map("n", "<leader>sb", function()
    Snacks.picker.lines()
end, { desc = "Buffer Lines" })

map("n", "<leader>sB", function()
    Snacks.picker.grep_buffers()
end, { desc = "Grep Open Buffers" })

map("n", "<leader>sg", function()
    Snacks.picker.grep()
end, { desc = "Grep" })

map({ "n", "x" }, "<leader>sw", function()
    Snacks.picker.grep_word()
end, { desc = "Visual selection or word" })

map("n", '<leader>s"', function()
    Snacks.picker.registers()
end, { desc = "Registers" })

map("n", "<leader>s/", function()
    Snacks.picker.search_history()
end, { desc = "Search History" })

map("n", "<leader>sa", function()
    Snacks.picker.autocmds()
end, { desc = "Autocmds" })

map("n", "<leader>sc", function()
    Snacks.picker.command_history()
end, { desc = "Command History" })

map("n", "<leader>sC", function()
    Snacks.picker.commands()
end, { desc = "Commands" })

map("n", "<leader>sd", function()
    Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })

map("n", "<leader>sD", function()
    Snacks.picker.diagnostics_buffer()
end, { desc = "Buffer Diagnostics" })

map("n", "<leader>sh", function()
    Snacks.picker.help()
end, { desc = "Help Pages" })

map("n", "<leader>sH", function()
    Snacks.picker.highlights()
end, { desc = "Highlights" })

map("n", "<leader>si", function()
    Snacks.picker.icons()
end, { desc = "Icons" })

map("n", "<leader>sj", function()
    Snacks.picker.jumps()
end, { desc = "Jumps" })

map("n", "<leader>sk", function()
    Snacks.picker.keymaps()
end, { desc = "Keymaps" })

map("n", "<leader>sl", function()
    Snacks.picker.loclist()
end, { desc = "Location List" })

map("n", "<leader>sm", function()
    Snacks.picker.marks()
end, { desc = "Marks" })

map("n", "<leader>sM", function()
    Snacks.picker.man()
end, { desc = "Man Pages" })

map("n", "<leader>sp", function()
    Snacks.picker.lazy()
end, { desc = "Search for Plugin Spec" })

map("n", "<leader>sq", function()
    Snacks.picker.qflist()
end, { desc = "Quickfix List" })

map("n", "<leader>sR", function()
    Snacks.picker.resume()
end, { desc = "Resume" })

map("n", "<leader>su", function()
    Snacks.picker.undo()
end, { desc = "Undo History" })

map("n", "<leader>uC", function()
    Snacks.picker.colorschemes()
end, { desc = "Colorschemes" })

-- LSP
map("n", "gd", function()
    Snacks.picker.lsp_definitions()
end, { desc = "Goto Definition" })

map("n", "gD", function()
    Snacks.picker.lsp_declarations()
end, { desc = "Goto Declaration" })

map("n", "gr", function()
    Snacks.picker.lsp_references()
end, { desc = "References", nowait = true })

map("n", "gI", function()
    Snacks.picker.lsp_implementations()
end, { desc = "Goto Implementation" })

map("n", "gy", function()
    Snacks.picker.lsp_type_definitions()
end, { desc = "Goto T[y]pe Definition" })

map("n", "<leader>ss", function()
    Snacks.picker.lsp_symbols()
end, { desc = "LSP Symbols" })

map("n", "<leader>sS", function()
    Snacks.picker.lsp_workspace_symbols()
end, { desc = "LSP Workspace Symbols" })

-- Buffer Management
map("n", "<leader>bd", function()
    Snacks.bufdelete()
end, { desc = "Delete Buffer" })

map("n", "<leader>bo", function()
    Snacks.bufdelete.other()
end, { desc = "Delete Other Buffers" })

--[[
-- Terminal & Tools
map({ "n", "t" }, "<c-/>", function()
	Snacks.terminal()
end, { desc = "Toggle Terminal" })
--]]

map("n", "<c-_>", function()
    Snacks.terminal()
end, { desc = "which_key_ignore" })

map("n", "<leader>cR", function()
    Snacks.rename.rename_file()
end, { desc = "Rename File" })

-- Zen & Focus
map("n", "<leader>z", function()
    Snacks.zen()
end, { desc = "Toggle Zen Mode" })

map("n", "<leader>Z", function()
    Snacks.zen.zoom()
end, { desc = "Toggle Zoom" })

-- Scratch & Notes
map("n", "<leader>.", function()
    Snacks.scratch()
end, { desc = "Toggle Scratch Buffer" })

map("n", "<leader>S", function()
    Snacks.scratch.select()
end, { desc = "Select Scratch Buffer" })

-- Notifications
map("n", "<leader>un", function()
    Snacks.notifier.hide()
end, { desc = "Dismiss All Notifications" })

-- Navigation
map({ "n", "t" }, "]]", function()
    Snacks.words.jump(vim.v.count1)
end, { desc = "Next Reference" })

map({ "n", "t" }, "[[", function()
    Snacks.words.jump(-vim.v.count1)
end, { desc = "Prev Reference" })

-- ========================================
-- YAZI
-- ========================================
map({ "n", "v" }, "<leader>e", "<cmd>Yazi toggle<cr>", { desc = "Open Yazi at the current file" })

map("n", "<leader>cw", "<cmd>Yazi cwd<cr>", { desc = "Open the file manager in nvim's working directory" })

map("n", "<c-up>", "<cmd>Yazi toggle<cr>", { desc = "Resume the last yazi session" })

-- ========================================
-- BUFFERLINE
-- ========================================
map("n", "<leader>be", function()
    Snacks.picker.buffers()
end, { desc = "Buffer picker" })

map("n", "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", { desc = "Toggle Pin" })
map("n", "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", { desc = "Delete Non-Pinned Buffers" })
map("n", "<leader>br", "<Cmd>BufferLineCloseRight<CR>", { desc = "Delete Buffers to the Right" })
map("n", "<leader>bl", "<Cmd>BufferLineCloseLeft<CR>", { desc = "Delete Buffers to the Left" })
-- map("n", "<leader>bo", "<Cmd>BufferLineCloseOthers<CR>", { desc = "Delete Other Buffers" })

-- Buffer navigation
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "[b", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "]b", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })

map("n", "[B", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer prev" })
map("n", "]B", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer next" })

-- Jump to specific buffers
map("n", "<leader>b1", "<cmd>BufferLineGoToBuffer 1<cr>", { desc = "Go to buffer 1" })
map("n", "<leader>b2", "<cmd>BufferLineGoToBuffer 2<cr>", { desc = "Go to buffer 2" })
map("n", "<leader>b3", "<cmd>BufferLineGoToBuffer 3<cr>", { desc = "Go to buffer 3" })
map("n", "<leader>b4", "<cmd>BufferLineGoToBuffer 4<cr>", { desc = "Go to buffer 4" })
map("n", "<leader>b5", "<cmd>BufferLineGoToBuffer 5<cr>", { desc = "Go to buffer 5" })
map("n", "<leader>b6", "<cmd>BufferLineGoToBuffer 6<cr>", { desc = "Go to buffer 6" })
map("n", "<leader>b7", "<cmd>BufferLineGoToBuffer 7<cr>", { desc = "Go to buffer 7" })
map("n", "<leader>b8", "<cmd>BufferLineGoToBuffer 8<cr>", { desc = "Go to buffer 8" })
map("n", "<leader>b9", "<cmd>BufferLineGoToBuffer 9<cr>", { desc = "Go to buffer 9" })
map("n", "<leader>b$", "<cmd>BufferLineGoToBuffer -1<cr>", { desc = "Go to last buffer" })

-- ========================================
-- FLASH
-- ========================================

map({ "n", "x", "o" }, "s", function()
    require("flash").jump()
end, { desc = "Flash", nowait = true })

map({ "n", "o", "x" }, "S", function()
    require("flash").treesitter()
end, { desc = "Flash Treesitter" })

map("o", "r", function()
    require("flash").remote()
end, { desc = "Remote Flash" })

map({ "o", "x" }, "R", function()
    require("flash").treesitter_search()
end, { desc = "Treesitter Search" })

map("c", "<c-s>", function()
    require("flash").toggle()
end, { desc = "Toggle Flash Search" })

-- ========================================
-- TOGGLETERM
-- ========================================

-- map({ "n", "t" }, "<leader><c-/>", "<cmd>ToggleTerm<cr>")

map({ "n", "t" }, "<c-/>", function()
    return _G.smart_terminal_toggle()
end)

-- ========================================
-- TROUBLE
-- ========================================

map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer Diagnostics (Trouble)" })
map("n", "<leader>cs", "<cmd>Trouble symbols toggle<cr>", { desc = "Symbols (Trouble)" })
map("n", "<leader>cS", "<cmd>Trouble lsp toggle<cr>", { desc = "LSP references/definitions/... (Trouble)" })
map("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
map("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

map("n", "[q", function()
    if require("trouble").is_open() then
        require("trouble").prev({ skip_groups = true, jump = true })
    else
        local ok, err = pcall(vim.cmd.cprev)
        if not ok then
            vim.notify(err, vim.log.levels.ERROR)
        end
    end
end, { desc = "Previous Trouble/Quickfix Item" })

map("n", "]q", function()
    if require("trouble").is_open() then
        require("trouble").next({ skip_groups = true, jump = true })
    else
        local ok, err = pcall(vim.cmd.cnext)
        if not ok then
            vim.notify(err, vim.log.levels.ERROR)
        end
    end
end, { desc = "Next Trouble/Quickfix Item" })

-- ========================================
-- GRUG-FAR
-- ========================================

-- Open search and replace
map("n", "<leader>sr", function()
    require("grug-far").open()
end, { desc = "Search and Replace" })

-- Search and replace with current word
map("n", "<leader>sR", function()
    require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })
end, { desc = "Search and Replace (word)" })

-- Search and replace with visual selection
map("v", "<leader>sr", function()
    require("grug-far").with_visual_selection()
end, { desc = "Search and Replace (visual)" })

-- ========================================
-- AERIAL
-- ========================================

map("n", "<leader>o", "<cmd>AerialToggle<cr>", { desc = "Toggle Outline" })

-- ========================================
-- INC-RENAME
-- ========================================

map("n", "<leader>rn", ":IncRename ", { desc = "Rename" })

-- ========================================
-- TODO-COMMENTS
-- ========================================

map("n", "<leader>td", "<cmd>TodoTelescope<cr>", { desc = "Todo Comments" })

-- ============================================================================
-- DAP KEYMAPS
-- ============================================================================

-- Debug session management
map("n", "<leader>dc", function()
    require("dap").continue()
end, { desc = "Debug: Continue" })

map("n", "<leader>dr", function()
    require("dap").restart()
end, { desc = "Debug: Restart" })

map("n", "<leader>dt", function()
    require("dap").terminate()
end, { desc = "Debug: Terminate" })

-- Stepping
map("n", "<leader>ds", function()
    require("dap").step_over()
end, { desc = "Debug: Step Over" })

map("n", "<leader>di", function()
    require("dap").step_into()
end, { desc = "Debug: Step Into" })

map("n", "<leader>do", function()
    require("dap").step_out()
end, { desc = "Debug: Step Out" })

-- Breakpoints
map("n", "<leader>db", function()
    require("dap").toggle_breakpoint()
end, { desc = "Debug: Toggle Breakpoint" })

map("n", "<leader>dB", function()
    require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug: Set Conditional Breakpoint" })

map("n", "<leader>dC", function()
    require("dap").clear_breakpoints()
end, { desc = "Debug: Clear All Breakpoints" })

-- UI
map("n", "<leader>du", function()
    require("dapui").toggle()
end, { desc = "Debug: Toggle UI" })

map("n", "<leader>de", function()
    require("dapui").eval()
end, { desc = "Debug: Evaluate Expression" })

map("v", "<leader>de", function()
    require("dapui").eval()
end, { desc = "Debug: Evaluate Selection" })

-- REPL
map("n", "<leader>dR", function()
    require("dap").repl.open()
end, { desc = "Debug: Open REPL" })

map("n", "<leader>dl", function()
    require("dap").run_last()
end, { desc = "Debug: Run Last" })

-- ============================================================================
-- NEOTEST KEYMAPS
-- ============================================================================

-- Test running
map("n", "<leader>tt", function()
    require("neotest").run.run()
end, { desc = "Test: Run Nearest" })
map("n", "<leader>tf", function()
    require("neotest").run.run(vim.fn.expand("%"))
end, { desc = "Test: Run File" })
map("n", "<leader>ta", function()
    require("neotest").run.run(vim.fn.getcwd())
end, { desc = "Test: Run All" })
map("n", "<leader>ts", function()
    require("neotest").run.stop()
end, { desc = "Test: Stop" })

-- Test debugging (integrates with your DAP setup)
map("n", "<leader>td", function()
    require("neotest").run.run({ strategy = "dap" })
end, { desc = "Test: Debug Nearest" })

-- Test UI
map("n", "<leader>to", function()
    require("neotest").output.open({ enter = true })
end, { desc = "Test: Show Output" })
map("n", "<leader>tO", function()
    require("neotest").output_panel.toggle()
end, { desc = "Test: Toggle Output Panel" })
map("n", "<leader>tS", function()
    require("neotest").summary.toggle()
end, { desc = "Test: Toggle Summary" })

-- Test navigation
map("n", "<leader>tn", function()
    require("neotest").jump.next({ status = "failed" })
end, { desc = "Test: Next Failed" })
map("n", "<leader>tp", function()
    require("neotest").jump.prev({ status = "failed" })
end, { desc = "Test: Prev Failed" })

-- Test watching (re-run tests on file changes)
map("n", "<leader>tw", function()
    require("neotest").watch.toggle(vim.fn.expand("%"))
end, { desc = "Test: Watch File" })

-- ============================================================================
-- RUST
-- ============================================================================

-- Only set these keymaps in Rust files
-- Rustaceanvim
vim.api.nvim_create_autocmd("FileType", {
    pattern = "rust",
    callback = function()
        local bufnr = vim.api.nvim_get_current_buf()

        -- Code actions
        map("n", "<leader>ca", function()
            vim.cmd.RustLsp("codeAction")
        end, { buffer = bufnr, desc = "Rust Code Action" })

        -- Hover actions (show more info than K)
        map("n", "<leader>ch", function()
            vim.cmd.RustLsp({ "hover", "actions" })
        end, { buffer = bufnr, desc = "Rust Hover Actions" })

        -- Explain error
        map("n", "<leader>ce", function()
            vim.cmd.RustLsp("explainError")
        end, { buffer = bufnr, desc = "Explain Error" })

        -- Open Cargo.toml
        map("n", "<leader>cC", function()
            vim.cmd.RustLsp("openCargo")
        end, { buffer = bufnr, desc = "Open Cargo.toml" })

        -- Parent module
        map("n", "<leader>cp", function()
            vim.cmd.RustLsp("parentModule")
        end, { buffer = bufnr, desc = "Parent Module" })

        -- Runnables (run/test current file)
        map("n", "<leader>cr", function()
            vim.cmd.RustLsp("runnables")
        end, { buffer = bufnr, desc = "Rust Runnables" })

        -- Debuggables
        map("n", "<leader>cD", function()
            vim.cmd.RustLsp("debuggables")
        end, { buffer = bufnr, desc = "Rust Debuggables" })

        -- Expand macro
        map("n", "<leader>cm", function()
            vim.cmd.RustLsp("expandMacro")
        end, { buffer = bufnr, desc = "Expand Macro" })

        -- Rebuild proc macros
        map("n", "<leader>cR", function()
            vim.cmd.RustLsp("rebuildProcMacros")
        end, { buffer = bufnr, desc = "Rebuild Proc Macros" })
    end,
})

-- Cargo.nvim
vim.api.nvim_create_autocmd("BufRead", {
    pattern = "Cargo.toml",
    callback = function()
        local opts = { buffer = true }

        -- Show info
        map("n", "K", function()
            require("crates").show_popup()
        end, vim.tbl_extend("force", opts, { desc = "Show Crate Info" }))

        -- Versions
        map("n", "<leader>cv", function()
            require("crates").show_versions_popup()
        end, vim.tbl_extend("force", opts, { desc = "Show Versions" }))

        map("n", "<leader>cf", function()
            require("crates").show_features_popup()
        end, vim.tbl_extend("force", opts, { desc = "Show Features" }))

        map("n", "<leader>cd", function()
            require("crates").show_dependencies_popup()
        end, vim.tbl_extend("force", opts, { desc = "Show Dependencies" }))

        -- Update
        map("n", "<leader>cu", function()
            require("crates").update_crate()
        end, vim.tbl_extend("force", opts, { desc = "Update Crate" }))

        map("v", "<leader>cu", function()
            require("crates").update_crates()
        end, vim.tbl_extend("force", opts, { desc = "Update Crates" }))

        map("n", "<leader>cU", function()
            require("crates").update_all_crates()
        end, vim.tbl_extend("force", opts, { desc = "Update All Crates" }))

        -- Upgrade (to latest, even if breaking)
        map("n", "<leader>cg", function()
            require("crates").upgrade_crate()
        end, vim.tbl_extend("force", opts, { desc = "Upgrade Crate" }))

        map("v", "<leader>cg", function()
            require("crates").upgrade_crates()
        end, vim.tbl_extend("force", opts, { desc = "Upgrade Crates" }))

        map("n", "<leader>cG", function()
            require("crates").upgrade_all_crates()
        end, vim.tbl_extend("force", opts, { desc = "Upgrade All Crates" }))

        -- Open docs/repo
        map("n", "<leader>cH", function()
            require("crates").open_homepage()
        end, vim.tbl_extend("force", opts, { desc = "Open Homepage" }))

        map("n", "<leader>cD", function()
            require("crates").open_documentation()
        end, vim.tbl_extend("force", opts, { desc = "Open Documentation" }))

        map("n", "<leader>cR", function()
            require("crates").open_repository()
        end, vim.tbl_extend("force", opts, { desc = "Open Repository" }))
    end,
})

-- Typst
map("n", "<leader>tp", function()
    local clients = vim.lsp.get_clients({ name = "tinymist" })
    if clients[1] then
        clients[1]:exec_cmd({
            command = "tinymist.startDefaultPreview",
            arguments = {},
        })
    end
end, { desc = "Typst preview" })
