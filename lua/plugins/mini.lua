return {
  {
    "nvim-mini/mini.nvim",
    version = false,
    config = function()
      -- 延迟执行背景同步，避免启动时冲突
      vim.defer_fn(function()
        local ok, misc = pcall(require, "mini.misc")
        if ok then
          misc.setup_termbg_sync()
        end
      end, 100)
    end,
  },
}
