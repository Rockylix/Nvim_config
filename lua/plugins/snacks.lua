return {
  "folke/snacks.nvim",
  priority = 1000,
  ---@type snacks.Config
  opts = {
    input = { enabled = true },
    picker = {
      enabled = true,
      ui_select = true,
    },
    image = {
      enabled = true,
      inline = true,
      backend = "wezterm",
    },
    statuscolumn = { enabled = true },
    bigfile = { enabled = true },
    bufferline = { enabled = true }, -- 新增，替换 bufferline.nvim
    dashboard = { enabled = true },
    indent = { enabled = true }, -- 已有，替换 indent-blankline.nvim
    notifier = { enabled = true }, -- 已有，替换 noice.nvim 通知部分
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true }, -- 已有，替换 nvim-scrollbar
    words = { enabled = true },
    terminal = { enabled = true },
    lazygit = { enabled = true },
  },
  keys = {
    {
      "<leader>nh",
      function()
        Snacks.notifier.show_history()
      end,
      desc = "Notification History",
    },
    {
      "<leader>ff",
      function()
        Snacks.picker.files()
      end,
      desc = "Find Files",
    },
  },
}
