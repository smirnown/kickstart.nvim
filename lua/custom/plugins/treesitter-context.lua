-- Pin the enclosing function/class/etc. to the top of the window while scrolling
return {
  'nvim-treesitter/nvim-treesitter-context',
  -- Newer commits need newer scss/vim parsers than our nvim-treesitter installs.
  -- Remove this pin after updating nvim-treesitter and running :TSUpdate.
  commit = '020b45f',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {
    max_lines = 4, -- cap on pinned lines, so deep nesting doesn't eat the screen
    multiline_threshold = 4, -- show only the first 4 lines of multi-line signatures
  },
  keys = {
    { '<leader>tc', '<cmd>TSContext toggle<CR>', desc = '[T]oggle sticky [C]ontext' },
  },
}
