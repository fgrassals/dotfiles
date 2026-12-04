return {
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      hints = { parameterNames = true, assignVariableTypes = true, compositeLiteralFields = true },
    },
  },
}
