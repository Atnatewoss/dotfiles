  return {
    "folke/tokyonight.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      require("tokyonight").setup({
        style = "storm",
        -- neutral grays over tokyonight's bluish backgrounds, lower contrast for long sessions
        on_colors = function(c)
          c.bg = "#262626"
          c.bg_dark = "#1f1f1f"
          c.bg_float = "#2c2c2c"
          c.bg_highlight = "#333333"
          c.bg_sidebar = "#232323"
          c.bg_statusline = "#1f1f1f"
          c.fg = "#c6c6c6"
          c.fg_dark = "#9a9a9a"
          c.comment = "#767676"
          c.border = "#3a3a3a"
        end,
      })
      vim.cmd([[colorscheme tokyonight-storm]])
    end,
  }
