return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              diagnosticSeverityOverrides = {
                reportMissingImports = "none",
              },
            },
            pythonPath = vim.fn.exepath("python3"),
          },
        },
      },
    },
  },
}
