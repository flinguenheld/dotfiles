-- Language servers (LSP): diagnostics style, server settings and the list of servers to start
-- Install the servers with Mason (configs/mason.lua) or your system; the LSP keys are in mappings.lua
-- Check which servers are attached with :checkhealth vim.lsp
-- ─────────────────────────────────────────────────────────────────────────────

local severity = vim.diagnostic.severity

-- Diagnostics: messages next to the code are drawn by tiny-inline-diagnostic (configs/tinydiagnostic.lua),
-- full message in a popup (<leader>ce)
vim.diagnostic.config {
  severity_sort = true, -- errors first (signs, popups)
  virtual_text = false, -- tiny-inline-diagnostic draws them instead (would show twice)
  float = { border = "single", source = true }, -- popup wraps long messages; shows which tool reported it
  signs = {
    text = {
      [severity.ERROR] = "",
      [severity.WARN] = "",
      [severity.INFO] = "",
      [severity.HINT] = "",
    },
  },
}

-- Server settings: read :h vim.lsp.config for the available options
-- Command, file types and project root come from nvim-lspconfig (:h lspconfig-all)

-- ─────────────────────────────────────────────────────────────────── Bash ────
-- Mason: bash-language-server, shellcheck (linting), shfmt (formatting) | Project root: .git

-- ──────────────────────────────────────────────────────────────────── Lua ────
-- Mason: lua-language-server, stylua
-- lazydev (plugins/init.lua) tells lua_ls about Neovim, this config and the plugins

-- ─────────────────────────────────────────────────────────────── Markdown ────
-- Mason: marksman, rumdl
-- Project root: .git or .marksman.toml (marksman options go in that file)

-- ───────────────────────────────────────────────────────────────── Python ────
-- Project environment: ruff (lint, format, imports), ty (types, completion, navigation)

vim.lsp.config("ruff", {
  on_attach = function(client)
    client.server_capabilities.hoverProvider = false -- ty shows the hover
  end,
})

-- ─────────────────────────────────────────────────────────────────── Rust ────
-- Mason: rust-analyzer | rustup: rustfmt, clippy

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" }, -- lints on save, not just compiler errors
    },
  },
})

-- ─────────────────────────────────────────────────────────────────────────────
-- Servers to start (lspconfig names), in alphabetical order

vim.lsp.enable {
  "bashls",
  "lua_ls",
  "marksman",
  "ruff",
  "rust_analyzer",
  "ty",
}
