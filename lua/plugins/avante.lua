return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  build = vim.fn.has("win32") ~= 0 and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
    or "make",
  version = false,
  opts = {
    provider = "deepseek",
    providers = {
      dpseek = {
        __inherited_from = "openai",
        endpoint = "https://api.deepseek.com",
        api_key_name = "AVANTE_DEEPSEEK_API_KEY",
        model = "deepseek-chat",
        timeout = 30000,
        extra_request_body = {
          temperature = 0.5,
          max_tokens = 4096,
        },
      },
    },
    input = {
      provider = "snacks",
      provider_opts = {
        title = "Avante",
        icon = " ",
      },
    },
    history = {
      max_tokens = 2048, -- 减少缓存的 token 数量
      carried_entry_count = 3, -- 限制对话时携带的历史消息条目数
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-telescope/telescope.nvim",
    "hrsh7th/nvim-cmp",
    "folke/snacks.nvim",
    "nvim-tree/nvim-web-devicons",
    "zbirenbaum/copilot.lua",
    {
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = { insert_mode = true },
          use_absolute_path = true,
        },
      },
    },
    {
      "MeanderingProgrammer/render-markdown.nvim",
      opts = { file_types = { "markdown", "Avante" } },
      ft = { "markdown", "Avante" },
    },
  },
}
