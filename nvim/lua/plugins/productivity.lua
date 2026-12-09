local autoformat_exclusions_group = vim.api.nvim_create_augroup("autoformat_exclusions", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = autoformat_exclusions_group,
  pattern = { "c", "cpp", "haskell", "lhaskell" },
  callback = function(event)
    vim.b[event.buf].autoformat = false
  end,
})

return {
  {
    "folke/trouble.nvim",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols" },
      { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP List" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List" },
      { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location List" },
    },
    opts = {
      focus = true,
      win = {
        border = "rounded",
      },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        rust = { "rustfmt", lsp_format = "fallback" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        python = { "ruff_format", "ruff_organize_imports", lsp_format = "fallback" },
        fish = { "fish_indent" },
      },
      formatters = {
        clang_format = {
          args = function(_, ctx)
            local has_clang_format = vim.fs.find(".clang-format", {
              path = vim.fn.fnamemodify(ctx.filename, ":p:h"),
              upward = true,
            })[1]
            local args = { "-assume-filename", "$FILENAME" }

            if not has_clang_format then
              vim.list_extend(args, { "--style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never}" })
            end

            return args
          end,
          range_args = function(_, ctx)
            local util = require("conform.util")
            local start_offset, end_offset = util.get_offsets_from_range(ctx.buf, ctx.range)
            local has_clang_format = vim.fs.find(".clang-format", {
              path = vim.fn.fnamemodify(ctx.filename, ":p:h"),
              upward = true,
            })[1]
            local args = {
              "-assume-filename",
              "$FILENAME",
              "--offset",
              tostring(start_offset),
              "--length",
              tostring(end_offset - start_offset),
            }

            if not has_clang_format then
              vim.list_extend(args, { "--style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never}" })
            end

            return args
          end,
        },
      },
    },
  },

  {
    "folke/flash.nvim",
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
        desc = "Remote Flash",
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
        desc = "Treesitter Search",
      },
    },
    opts = {
      modes = {
        char = {
          jump_labels = true,
        },
      },
    },
  },

  {
    "stevearc/oil.nvim",
    lazy = false,
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open Parent Directory" },
      { "<leader>fo", "<cmd>Oil --float<cr>", desc = "Oil Float" },
    },
    opts = {
      default_file_explorer = true,
      columns = {
        "icon",
      },
      delete_to_trash = false,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
        natural_order = "fast",
      },
      float = {
        padding = 2,
        max_width = 90,
        max_height = 0,
        border = "rounded",
        win_options = {
          winblend = 0,
        },
      },
      keymaps = {
        ["<C-h>"] = false,
        ["<C-l>"] = false,
        ["q"] = "actions.close",
        ["<leader>h"] = "actions.toggle_hidden",
      },
    },
  },
}
