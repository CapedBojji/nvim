vim.g.lazyvim_rust_diagnostics = 'bacon-ls'

local diagnostics = vim.g.lazyvim_rust_diagnostics or 'rust-analyzer'

return {
  -- LSP for Cargo.toml
  {
    'Saecki/crates.nvim',
    event = { 'BufRead Cargo.toml' },
    opts = {
      completion = {
        crates = {
          enabled = true,
        },
      },
      lsp = {
        enabled = true,
        actions = true,
        completion = true,
        hover = true,
      },
    },
  },
}
