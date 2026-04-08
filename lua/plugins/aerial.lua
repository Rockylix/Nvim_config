return {
  "stevearc/aerial.nvim",
  opts = {},
  keys = {
    -- 打开/关闭大纲
    { "<leader>o", "<cmd>AerialToggle! left<CR>", desc = "Outline" },
    -- 跳转到上一个符号
    { "[[", "<cmd>AerialPrev<CR>", desc = "Aerial Previous" },
    -- 跳转到下一个符号
    { "]]", "<cmd>AerialNext<CR>", desc = "Aerial Next" },
  },
}
