return {
    "folke/trouble.nvim",
    opts = {},
    keys = {
        { "<leader>tt", function() require("trouble").toggle("diagnostics") end, desc = "All errors" },
        { "<leader>tn", function() require("trouble").next({ jump = true }) end, desc = "Next error" },
        { "<leader>tp", function() require("trouble").prev({ jump = true }) end, desc = "Previous error" },
    },
}
