-- AI inline completion from Claude (minuet-ai). Needs ANTHROPIC_API_KEY (~/.zshrc.local).
-- Tab-to-accept lives in blink's keymap in init.lua, since blink owns <Tab>.
vim.pack.add { 'https://github.com/milanglacier/minuet-ai.nvim' }
require('minuet').setup {
  provider = 'claude',
  -- Thinking adds latency before the first token; completions don't need it
  provider_options = { claude = { optional = { thinking = { type = 'disabled' } } } },
  virtualtext = { auto_trigger_ft = { '*' } },
}
