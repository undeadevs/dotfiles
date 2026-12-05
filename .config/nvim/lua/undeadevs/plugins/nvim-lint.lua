return {
  "mfussenegger/nvim-lint",
  opts = {},
  config = function()
    require("lint").linters_by_ft = {
      -- javascript = { "biomejs" },
      -- typescript = { "biomejs" },
      gdscript = { "gdlint" },
      -- php = { "phpstan" },
    }

    vim.api.nvim_create_autocmd({ "BufRead", "BufWritePost" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}
