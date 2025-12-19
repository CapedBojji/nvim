-- return {
--   {
--     'LazyVim/LazyVim',
--     opts = {
--       colorscheme = 'gruvbox',
--     },
--   },
--   {
--     'gruvbox.nvim',
--     opts = {
--       terminal_colors = true,
--     },
--   },
-- }

return {
  {
    'ellisonleao/gruvbox.nvim',
    name = 'gruvbox',
    priority = 1000,
    opts = {
      transparent_mode = true,
    },
  },
  {
    'LazyVim/LazyVim',
    opts = {
      colorscheme = 'gruvbox',
    },
  },
}
