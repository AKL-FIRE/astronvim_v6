return {
  {
    "milanglacier/minuet-ai.nvim",
    enabled = false,
    event = "InsertEnter",
    config = function()
      require("minuet").setup {
        -- virtualtext = {
        --   auto_trigger_ft = { "lua", "go", "cpp", "python", "java" },
        --   keymap = {
        --     -- accept whole completion
        --     accept = "<C-c>",
        --   },
        --   show_on_completion_menu = true,
        -- },
        provider = "openai_fim_compatible",
        n_completions = 1, -- recommend for local model for resource saving
        -- I recommend beginning with a small context window size and incrementally
        -- expanding it, depending on your local computing power. A context window
        -- of 512, serves as an good starting point to estimate your computing
        -- power. Once you have a reliable estimate of your local computing power,
        -- you should adjust the context window to a larger value.
        context_window = 1024,
        provider_options = {
          openai_fim_compatible = {
            -- For Windows users, TERM may not be present in environment variables.
            -- Consider using APPDATA instead.
            api_key = "TERM",
            name = "Llama.cpp",
            end_point = "http://10.37.7.67:8012/v1/completions",
            -- The model is set by the llama-cpp server and cannot be altered
            -- post-launch.
            model = "PLACEHOLDER",
            optional = {
              max_tokens = 128,
              top_p = 0.8,
              top_k = 20,
              temperature = 0.7,
              repetition_penalty = 1.05,
            },
            -- Llama.cpp does not support the `suffix` option in FIM completion.
            -- Therefore, we must disable it and manually populate the special
            -- tokens required for FIM completion.
            template = {
              prompt = function(context_before_cursor, context_after_cursor, _)
                return "<|fim_prefix|>"
                  .. context_before_cursor
                  .. "<|fim_suffix|>"
                  .. context_after_cursor
                  .. "<|fim_middle|>"
              end,
              suffix = false,
            },
          },
        },
      }
    end,
    specs = {
      {
        "saghen/blink.cmp",
        optional = true,
        opts = {
          sources = {
            default = { "minuet" },
            providers = {
              minuet = {
                name = "minuet",
                module = "minuet.blink",
                async = true,
                timeout_ms = 3000,
                score_offset = 50,
                transform_items = function(_, items)
                  for _, item in ipairs(items) do
                    item.kind_icon = "󰁤"
                    item.kind_name = "Minuet"
                  end
                  return items
                end,
              },
            },
          },
          completion = { trigger = { prefetch_on_insert = false } },
        },
      },
    },
  },
}
