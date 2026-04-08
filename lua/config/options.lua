-- 基础设置
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

-- 以下是常用基础配置
opt.relativenumber = true -- 相对行号
opt.number = true         -- 显示行号
opt.cursorline = true     -- 高亮当前行
opt.shiftwidth = 2        -- 缩进宽度
opt.tabstop = 2           -- Tab宽度
opt.expandtab = true      -- 空格代替Tab
opt.ignorecase = true     -- 搜索忽略大小写
opt.smartcase = true      -- 搜索智能大小写
opt.mouse = "a"           -- 启用鼠标



