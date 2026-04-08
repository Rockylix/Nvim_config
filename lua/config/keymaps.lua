local map = vim.keymap.set

-- 1. 文件管理
map("n", "<leader>e", function() Snacks.explorer() end, { desc = "打开/关闭文件树" })
map("n", "<leader>bc", function() Snacks.bufdelete() end, { desc = "关闭当前标签页" })

-- 2. 搜索/查找 (f 组)
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "搜索文件" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "全局搜索文本" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "搜索已打开文件" })

-- 3. LSP 代码跳转
map("n", "gd", vim.lsp.buf.definition, { desc = "跳转到定义" })
map("n", "gr", function() Snacks.picker.lsp_references() end, { desc = "查看引用/调用" })
map("n", "K", vim.lsp.buf.hover, { desc = "显示悬浮帮助" })

-- 4. 标签页导航
map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "切换到右侧标签" })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "切换到左侧标签" })
