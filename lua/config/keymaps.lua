-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.g.mapleader = " "

local keymap = vim.keymap

-- trouble and diagnostics
-- Light floating diagnostic for current line
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- blink.cmp, navigate results menu up and donw
vim.keymap.set("i", "<C-j>", function()
  if require("blink.cmp").is_visible() then
    require("blink.cmp").select_next()
  else
    return "<C-j>"
  end
end, { expr = true, desc = "Next completion item" })

vim.keymap.set("i", "<C-k>", function()
  if require("blink.cmp").is_visible() then
    require("blink.cmp").select_prev()
  else
    return "<C-k>"
  end
end, { expr = true, desc = "Previous completion item" })

keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- increment and decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Vertical split" })
keymap.set("n", "<leader>ss", "<C-w>s", { desc = "Horizontal split" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make vertical windows the same size" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

local resize_opts = { noremap = true, silent = true }

keymap.set("n", "<M-h>", "<cmd>vertical resize -2<CR>", resize_opts)
keymap.set("n", "<M-l>", "<cmd>vertical resize +2<CR>", resize_opts)
keymap.set("n", "<M-j>", "<cmd>resize +2<CR>", resize_opts)
keymap.set("n", "<M-k>", "<cmd>resize -2<CR>", resize_opts)

-- tab management
keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "open new tab" })
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "close current tab" })
keymap.set("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "go to next tab" })
keymap.set("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "go to previous tab" })
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "open current buffer in new tab" })
