return {
  "akinsho/toggleterm.nvim",
  config = function()
    require("toggleterm").setup({
      shade_terminals = false,
    })

    local Terminal = require("toggleterm.terminal").Terminal
    local claude = Terminal:new({
      cmd = "claude",
      direction = "horizontal",
      size = function()
        return math.floor(vim.o.columns * 0.4)
      end,
      hidden = true,
      on_open = function()
        vim.cmd("startinsert!")
      end,
    })

    -- 开/关 Claude（隐藏时 nvim 自动恢复全屏，历史保留）
    vim.keymap.set("n", "<leader>cc", function()
      claude:toggle()
    end, { desc = "Toggle Claude" })
    vim.keymap.set("t", "<C-c>", "<C-\\><C-n>", { desc = "Exit terminal insert mode" })
  end,
}
