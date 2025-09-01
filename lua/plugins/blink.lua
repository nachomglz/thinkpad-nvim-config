return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      -- Set your preferred navigation
      ["<C-j>"] = { "select_next" },
      ["<C-k>"] = { "select_prev" },

      -- Keep other useful defaults
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = { "accept", "fallback" },
      ["<C-e>"] = { "cancel" },
    },
  },
}
