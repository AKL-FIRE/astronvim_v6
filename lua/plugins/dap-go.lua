return {
  "leoluz/nvim-dap-go",
  opts = {
    delve = {
      path = os.getenv "DELVE_PATH" or "dlv",
    },
  },
}
