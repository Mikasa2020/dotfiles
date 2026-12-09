return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        update_in_insert = true,
      },
      servers = {
        hls = {
          -- HLS is managed by ghcup, so don't install a duplicate through Mason.
          mason = false,
          -- Also start HLS for standalone .hs files without a Cabal/Stack project.
          root_dir = function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            local root = require("lspconfig.util").root_pattern(
              "hie.yaml",
              "stack.yaml",
              "cabal.project",
              "*.cabal",
              "package.yaml"
            )(fname)
            on_dir(root or vim.fs.dirname(fname))
          end,
        },
      },
    },
  },
}
