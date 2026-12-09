-- Run :TSUpdate after nvim-treesitter installs/updates.
-- Must be registered BEFORE vim.pack.add().
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local d = ev.data
    if d.spec and d.spec.name == "nvim-treesitter" and (d.kind == "install" or d.kind == "update") then
      if not d.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      pcall(vim.cmd, "TSUpdate")
    end
  end,
})

local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  -- colorscheme
  gh("folke/tokyonight.nvim"),
  -- file tree
  gh("nvim-tree/nvim-tree.lua"),
  gh("nvim-tree/nvim-web-devicons"),
  -- fuzzy finder
  gh("nvim-lua/plenary.nvim"),
  gh("nvim-telescope/telescope.nvim"),
  -- editing
  gh("windwp/nvim-autopairs"),
  -- lisp (repl workflow)
  gh("Olical/conjure"),
  -- tooling
  gh("mason-org/mason.nvim"),
  gh("mason-org/mason-lspconfig.nvim"),
  gh("neovim/nvim-lspconfig"), -- default server definitions
  -- treesitter: pin to main
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
})

-- Colorscheme (kept as-is)
require("tokyonight").setup({
  style = "storm",
  -- neutral grays over tokyonight's bluish backgrounds, lower contrast for long sessions
  on_colors = function(c)
    c.bg = "#262626"
    c.bg_dark = "#1f1f1f"
    c.bg_float = "#2c2c2c"
    c.bg_highlight = "#333333"
    c.bg_sidebar = "#232323"
    c.bg_statusline = "#1f1f1f"
    c.fg = "#c6c6c6"
    c.fg_dark = "#9a9a9a"
    c.comment = "#767676"
    c.border = "#3a3a3a"
  end,
})
vim.cmd.colorscheme("tokyonight-storm")

-- nvim-tree
require("nvim-tree").setup({
  renderer = { group_empty = true },
})
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })

-- Telescope
require("telescope").setup({})
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })

-- Autopairs
require("nvim-autopairs").setup()

-- Mason
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "clangd", "pyright", "ruff", "lua_ls", "ts_ls", "rust_analyzer", "csharp_ls" },
  automatic_enable = true,
})
