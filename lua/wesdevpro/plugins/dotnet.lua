return {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope.nvim",
        "mfussenegger/nvim-dap",
    },
    config = function()
        require("easy-dotnet").setup({
            picker = "telescope",
            auto_bootstrap_namespace = { type = "file_scoped", enabled = true },
        })

        local dap = require("dap")
        vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: start or continue" })
        vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, { desc = "Debug: breakpoint" })
        vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
        vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Debug: step into" })
        vim.keymap.set("n", "<leader>nb", "<cmd>Dotnet build<CR>", { desc = ".NET: build" })
        vim.keymap.set("n", "<leader>nr", "<cmd>Dotnet run<CR>", { desc = ".NET: run" })
        vim.keymap.set("n", "<leader>nt", "<cmd>Dotnet testrunner<CR>", { desc = ".NET: tests" })
    end,
}
