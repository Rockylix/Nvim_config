-- LSP 高级功能配置
-- 启用完整的语言服务器功能：重构、智能提示、快速修复等

return {
  {
    "neovim/nvim-lspconfig",
    event = "LazyFile",
    dependencies = {
      "mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "cpp",
	"cuda",
        "lua",
        "python",
        "vim",
        "yaml",
        "json",
      },
    },
  },

  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "bash-language-server",
        "clangd",
	"clang-format",
	"prettier",
        "pyright",
        "lua-language-server",
        "json-lsp",
        "yaml-language-server",
        "marksman",
      })
    end,
  },

  {
    "nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = true },
      codelens = { enabled = true },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        bash = { "shfmt" },
	markdown = {"prettier"},
      },
    },
  },
}
