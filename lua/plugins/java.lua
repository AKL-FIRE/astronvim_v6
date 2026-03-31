return {
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      settings = {
        java = {
          configuration = {
            runtimes = {
              {
                name = "JavaSE-1.8",
                path = "/opt/tiger/jdk/jdk1.8.0_131/",
              },
              {
                name = "JavaSE-11",
                path = "/opt/tiger/jdk/jdk11/",
              },
              {
                name = "JavaSE-17",
                path = "/opt/tiger/jdk/jdk17/",
              },
              {
                name = "JavaSE-21",
                path = "/opt/tiger/jdk/jdk21/",
              },
            },
          },
        },
      },
    },
  },
}
