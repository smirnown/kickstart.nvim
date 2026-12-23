-- Inside Rex (no tmux): move between nvim windows, and at the edge hand off to
-- `rex focus <direction>`, the way nvim-tmux-navigation hands off to tmux.
local in_rex = vim.env.REX_SERVER ~= nil and vim.env.TMUX == nil

local function rex_nav(wincmd, direction)
  return function()
    local win = vim.api.nvim_get_current_win()
    vim.cmd('wincmd ' .. wincmd)
    if vim.api.nvim_get_current_win() == win then
      local rex = vim.fn.exepath 'rex'
      if rex ~= '' then
        vim.system { rex, 'focus', direction }
      end
    end
  end
end

return {
  'alexghergh/nvim-tmux-navigation',
  config = function()
    if in_rex then
      local map = function(lhs, fn, desc)
        vim.keymap.set('n', lhs, fn, { silent = true, desc = desc })
      end
      map('<C-h>', rex_nav('h', 'left'), 'Navigate left (nvim or Rex)')
      map('<C-j>', rex_nav('j', 'down'), 'Navigate down (nvim or Rex)')
      map('<C-k>', rex_nav('k', 'up'), 'Navigate up (nvim or Rex)')
      map('<C-l>', rex_nav('l', 'right'), 'Navigate right (nvim or Rex)')
      return
    end

    require('nvim-tmux-navigation').setup {
      disable_when_zoomed = true, -- defaults to false
      keybindings = {
        left = '<C-h>',
        down = '<C-j>',
        up = '<C-k>',
        right = '<C-l>',
        last_active = '<C-\\>',
        next = '<C-Space>',
      },
    }
  end,
}
