local languages = { "javascript", "typescript", "tsx", "c", "c_sharp", "lua", "astro", "vue", "html", "css" }

return {
   {
      "nvim-treesitter/nvim-treesitter",
      branch = "main",
      lazy = false,
      build = ":TSUpdate",
      config = function()
         require("nvim-treesitter").install(languages)
         vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
               pcall(vim.treesitter.start, args.buf)
            end,
         })
      end,
   },
   {
      "nvim-treesitter/nvim-treesitter-context",
      event = { "BufReadPost", "BufWritePost", "BufNewFile" },
      opts = {
         mode = "cursor",
         max_lines = 1,
      },
      keys = {
         {
            "<leader>ut",
            function()
               require("treesitter-context").toggle()
            end,
            desc = "Toggle Treesitter Context",
         },
      },
   },
}
