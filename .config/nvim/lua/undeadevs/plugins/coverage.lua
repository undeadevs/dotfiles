return {
  "andythigpen/nvim-coverage",
  version = "*",
  config = function()
    require("coverage").setup({
      -- highlights = {
      --   -- customize highlight groups created by the plugin
      --   covered = { fg = "#C3E88D" }, -- supports style, fg, bg, sp (see :h highlight-gui)
      --   uncovered = { fg = "#F07178" },
      -- },
      -- signs = {
      --   -- use your own highlight groups or text markers
      --   covered = { hl = "CoverageCovered", text = "▎" },
      --   uncovered = { hl = "CoverageUncovered", text = "▎" },
      -- },
      auto_reload = true,
    })
  end,
}
