-- tiny-inline-diagnostic: LSP messages next to the code, long ones wrapped to fit the window
-- Replaces Neovim's virtual_text (turned off in lspconfig.lua); full message popup stays on <leader>ce
-- Turn it on / off with :TinyInlineDiag toggle
-- See all options: https://github.com/rachartier/tiny-inline-diagnostic.nvim
-- ─────────────────────────────────────────────────────────────────────────────

return {
  preset = "powerline", -- bubbles, classic, minimal, powerline, ghost, simple…
  options = {
    show_source = { enabled = true }, -- which tool reported it (ruff, ty…), like the popup
    multilines = { enabled = true }, -- messages on every line, not just the cursor line
  },
}
