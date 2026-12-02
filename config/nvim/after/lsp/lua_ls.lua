-- lua_ls sends no inlay hints unless asked.
return {
  settings = {
    Lua = {
      hint = { enable = true },
    },
  },
}
