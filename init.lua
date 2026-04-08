-- ⭐ 必须放最前面
vim.g.python3_host_prog = vim.fn.expand("~/.venvs/nvim/bin/python")
-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
-- 全选
vim.keymap.set('n', '<C-a>', 'ggVG', { desc = 'Select all' })

-- 使用 autocmd 确保在进入任何缓冲区时都禁用自动注释续行
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    -- r: 在插入模式下按回车自动添加注释符
    -- o: 在普通模式下按 o 或 O 自动添加注释符
    -- c: 自动折行注释（可选，看你需求）
    vim.opt.formatoptions:remove({ "r", "o" })
  end,
})
