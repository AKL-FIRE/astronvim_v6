---@type LazySpec
return {
  "nvim-neotest/neotest",
  lazy = true,
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-treesitter/nvim-treesitter",
    {
      "fredrikaverpil/neotest-golang",
      optional = true,
    },
  },
  opts = function(_, opts)
    local opt = {
      adapters = {
        require "neotest-golang" {
          go_test_args = { "-v", "-gcflags=all=-l -N", "-count=1", "-timeout=60s" },
        },
        require "neotest-python" {
          dap = { justMyCode = false },
          runner = "pytest",
          python = function() return vim.fn.getenv "VIRTUAL_ENV" .. "/bin/python" end,
        },
      },
    }
    return require("astrocore").extend_tbl(opts, opt)
  end,
}
