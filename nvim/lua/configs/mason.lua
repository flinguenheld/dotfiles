-- Mason packages installed automatically at startup (mason-tool-installer), in ~/.local/share/nvim/mason
-- Use Mason names here (see :Mason), e.g. "rust-analyzer", not "rust_analyzer"
-- Commands: :MasonToolsInstall, :MasonToolsUpdate, :MasonToolsClean (removes packages not in this list)
-- ─────────────────────────────────────────────────────────────────────────────

return {
  ensure_installed = {
    "bash-language-server", -- needs npm
    "lua-language-server",
    "rumdl",
    "rust-analyzer", -- Neovim's own copy, comes before rustup's in Neovim's PATH
    "shellcheck", -- Bash linting, run by bash-language-server
    "shfmt", -- Bash formatting
    "stylua",
    "tree-sitter-cli", -- builds the Treesitter parsers (configs/treesitter.lua); needs a C compiler too
  },
}
