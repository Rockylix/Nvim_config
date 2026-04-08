return {
  {
    "folke/flash.nvim",
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "飞速跳转(s+字符)",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "飞速选中区域",
      },
    },
  },
  {
    "stevearc/aerial.nvim",
    keys = {
      { "<leader>st", "<cmd>AerialToggle<CR>", desc = "打开代码右侧大纲" },
    },
    opts = { layout = { min_width = 28 } },
  },
}
