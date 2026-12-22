return {
    "mfussenegger/nvim-dap",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
        local dap = require("dap")
        local server = vim.fn.stdpath("data")
            .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js"

        for _, name in ipairs({ "pwa-node", "pwa-chrome" }) do
            dap.adapters[name] = {
                type = "server",
                host = "localhost",
                port = "${port}",
                executable = { command = "node", args = { server, "${port}" } },
            }
        end

        local browser = {
            type = "pwa-chrome",
            request = "launch",
            name = "Browser: open the running dev server",
            url = function()
                return vim.fn.input("URL: ", "http://localhost:5173")
            end,
            webRoot = "${workspaceFolder}",
            runtimeExecutable = vim.fn.exepath("chromium") ~= "" and vim.fn.exepath("chromium") or nil,
            sourceMaps = true,
        }
        local node = {
            type = "pwa-node",
            request = "launch",
            name = "Node: run this file",
            program = "${file}",
            cwd = "${workspaceFolder}",
            sourceMaps = true,
        }

        for _, ft in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
            dap.configurations[ft] = { browser, node }
        end
        dap.configurations.vue = { browser }
    end,
}
