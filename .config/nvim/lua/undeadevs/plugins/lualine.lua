return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    options = {
      theme = "auto",
    },
  },
  config = function(_, opts)
    require("lualine").setup(opts)
    vim.opt.laststatus = 0
    if vim.env.TMUX then
      vim.api.nvim_create_autocmd({ "FocusGained", "ColorScheme", "BufEnter" }, {
        callback = function()
          vim.defer_fn(function()
            vim.opt.laststatus = 0
          end, 100)
        end,
      })

      vim.o.laststatus = 0
    end
  end,
}
