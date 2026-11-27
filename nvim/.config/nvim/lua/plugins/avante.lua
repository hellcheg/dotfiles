return {
  {
    "yetone/avante.nvim",
    build = "make BUILD_FROM_SOURCE=false",
    opts = {
      provider = "openrouter",
      mode = "agentic",
      providers = {
        openrouter = {
          __inherited_from = "openai",
          api_key_name = "OPENROUTER_API_KEY",
          model = "anthropic/claude-sonnet-5.5",
          endpoint = "https://openrouter.ai/api/v1",
          extra_request_body = {
            max_tokens = 8192,
          },
        },
        openrouter_free = {
          __inherited_from = "openai",
          endpoint = "https://openrouter.ai/api/v1",
          api_key_name = "OPENROUTER_API_KEY",
          model = "qwen/qwen3-coder:free",
        },
      },
    },
    dependencies = {
      "ColinKennedy/mega.logging",
      "ColinKennedy/mega.cmdparse",
    },
  },
}
