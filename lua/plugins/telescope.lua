return {
  "nvim-telescope/telescope.nvim",
  opts = {
    defaults = {
      -- Use ripgrep for live_grep
      vimgrep_arguments = {
        "rg",
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
        "--hidden", -- Include hidden files by default
        "--glob=!.git/*", -- Exclude .git directory
      },
    },
  },
  keys = {
    -- Override/disable default LazyVim keymaps
    { "<leader>sg", false }, -- Disable default live grep
    { "<leader>sG", false }, -- Disable default live grep (hidden)
    { "<leader>/", false }, -- Disable default grep in root

    -- Your custom keymaps
    { "<leader>fs", "<cmd>Telescope live_grep<cr>", desc = "Grep files (ripgrep)" },
    {
      "<leader>fe",
      function()
        require("telescope.builtin").find_files({
          prompt_title = "Environment Files",
          find_command = { "rg", "--files", "--glob", "*.env*", "--hidden" },
        })
      end,
      desc = "Find environment files",
    },
    {
      "<leader>fh",
      function()
        require("telescope.builtin").find_files({
          prompt_title = "Hidden Files",
          hidden = true,
          no_ignore = true,
        })
      end,
      desc = "Find hidden files",
    },
    -- Keep the default find files (already works as you want)
    -- { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
  },
}
