return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      -- 核心高亮与缩进
      highlight = { enable = true },
      indent = { enable = true },
      
      -- 自动安装你需要的语言
      ensure_installed = {
        "c",
        "cpp",
        "python",
        "bash",
        "lua",
        "markdown",
        "markdown_inline", -- 增强 Markdown 内部代码块的高亮
        "vim",
        "vimdoc",
      },
    },
  },
}
