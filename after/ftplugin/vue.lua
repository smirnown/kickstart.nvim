-- Make % work better on tags. Neovim's own pattern:
--   * matches name prefixes, so <AForm> gets confused with <AFormGroup>
--   * counts self-closing tags like <div /> as opening tags
local old = [[<\@<=\([^/][^ \t>]*\)[^>]*\%(>\|$\):<\@<=/\1>]]

local name = [[<\@<=\([^/][^ \t>/]*\)\%([ \t>/]\|$\)\@=]]
-- Skips quoted values, so a > inside an attribute doesn't end the tag
local not_self_closing = [[\%(\%("\_[^"]*"\|'\_[^']*'\|\_[^>"']\)*/\@<=>\)\@!]]
local new = name .. not_self_closing .. [[[^>]*\%(>\|$\):<\@<=/\1>]]

local words = vim.b.match_words
if words then
  local s, e = words:find(old, 1, true)
  if s then
    vim.b.match_words = words:sub(1, s - 1) .. new .. words:sub(e + 1)
  end
end
