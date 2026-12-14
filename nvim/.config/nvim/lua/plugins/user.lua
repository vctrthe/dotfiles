return {
  -- Catppuccin Mocha (plugin catppuccin already carried by LazyVim)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavor = "mocha",
      transparent_background = true,
      float = { transparent = true, solid = false },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin" } },

  -- Tab for autocomplete suggestions, like VSCode
  { "saghen/blink.cmp", opts = { keymap = { preset = "super-tab" } } },

  -- neo-tree: filtered files stays visible (dimmed) and can be selected
  {
    "nvim-neo-tree/neo-tree.nvim",
    optional = true,
    opts = {
      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = true,
          never_show = { ".git", ".DS_Store" },
        },
      },
    },
  },

  -- snacks explorer: show dotfiles & gitignored files
  {
    "folke/snacks.nvim",
    opts = {
      lazygit = { configure = false },
      picker = {
        sources = {
          explorer = { hidden = true, ignored = true },
        },
      },
    },
  },
}
