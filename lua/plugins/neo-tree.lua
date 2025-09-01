return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    -- Keep the main explorer keymap
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorer NeoTree (toggle)" },

    -- Disable the conflicting root dir keymap
    { "<leader>fe", false },
    { "<leader>fE", false }, -- Also disable this variant if it exists
  },
}
