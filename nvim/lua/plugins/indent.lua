return {
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = {
        char = "▏",
      },
      scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        highlight = {
          "RainbowRed",
          "RainbowYellow",
          "RainbowBlue",
          "RainbowOrange",
          "RainbowGreen",
          "RainbowViolet",
          "RainbowCyan",
        },
      },
    },
    config = function(_, opts)
      local hooks = require("ibl.hooks")
      hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
        vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#f5c2e7" })
        vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#cba6f7" })
        vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#89b4fa" })
        vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#89dceb" })
        vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#b4befe" })
        vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#f5c2e7" })
        vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#94e2d5" })
      end)
      require("ibl").setup(opts)
    end,
  },
}
