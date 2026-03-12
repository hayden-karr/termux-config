local function load_plugins()
    local plugins_dir = vim.fn.stdpath("config") .. "/lua/plugins"

    local plugin_files = vim.fs.find(function(name, path)
        return name:match("%.lua$") and name ~= "init.lua"
    end, {
        path = plugins_dir,
        type = "file",
        limit = math.huge,
    })

    for _, file in ipairs(plugin_files) do
        local relative_path = file:gsub("^" .. vim.pesc(plugins_dir .. "/"), "")
        local module = relative_path:gsub("%.lua$", ""):gsub("/", ".")
        local full_module = "plugins." .. module

        local ok, err = pcall(require, full_module)
        if not ok then
            vim.notify("Error loading plugin: " .. full_module .. "\n" .. err, vim.log.levels.ERROR)
        end
    end
end

load_plugins()
