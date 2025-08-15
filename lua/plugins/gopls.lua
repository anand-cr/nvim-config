return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              completeUnimported = true, -- suggest imports automatically
              usePlaceholders = true, -- fill in function params
              staticcheck = true, -- run static analysis
            },
          },
        },
      },
    },
  },
}
