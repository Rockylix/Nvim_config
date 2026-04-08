return {
  'saghen/blink.cmp',
  -- 如果你还没安装 blink-copilot，记得把它加在依赖里
  dependencies = { 'giuxtaposition/blink-cmp-copilot' },
  version = '*', -- 推荐锁定版本

  -- 在 opts 中写配置，lazy.nvim 会自动调用 setup(opts)
  opts = {
    keymap = {
      preset = 'none',
      ['<Tab>'] = { 'accept', 'fallback' },
      ['<CR>'] = { 'fallback' },

      ['<C-n>'] = { 'select_next', 'fallback' },
      ['<C-p>'] = { 'select_prev', 'fallback' },

      ['<C-space>'] = { 'show', 'show_documentation', 'hide' },
      ['<C-e>'] = { 'hide' },
    },

    completion = {
      ghost_text = { enabled = true },
      list = {
        selection = {
          preselect = true,      -- 菜单弹出时默认选中第一项
          auto_insert = false    -- 不自动插入文本
        }
      },
    },

    sources = {
      -- 默认来源
      default = { 'copilot', 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        copilot = {
          name = "copilot",
          module = "blink-copilot",
          score_offset = 100,
          async = true,
        },
      },
    },
  },
}
