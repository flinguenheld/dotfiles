-- Autocommands: code that runs on events (save, filetype…)
-- Loaded from init.lua after the plugins
-- See :h autocmd-events for the list of events
-- ─────────────────────────────────────────────────────────────────────────────

local autocmd = vim.api.nvim_create_autocmd

-- ────────────────────────────────────────────────────────── Trim on save ────

-- Before saving: remove spaces at line ends and empty lines at the end of the file
-- (like Helix trim-trailing-whitespace + trim-final-newlines; formatters often do it too)
-- Skipped for the file types below
local no_trim = {
  "markdown",
  "diff",
  "mail",
}
autocmd("BufWritePre", {
  callback = function()
    if not vim.bo.modifiable then return end -- e.g. saving :checkhealth output with :w
    if vim.list_contains(no_trim, vim.bo.filetype) then return end
    local view = vim.fn.winsaveview()
    vim.cmd [[keeppatterns %s/\s\+$//e]]
    vim.cmd [[keeppatterns %s/\n\+\%$//e]]
    vim.fn.winrestview(view)
  end,
})

-- ────────────────────────────────────────────────── Comment continuation ────

-- Don't continue comments on the next line (Enter in Insert mode, o / O), like Helix continue-comments = false
-- Done on FileType because each file type sets its own formatoptions
autocmd("FileType", {
  callback = function() vim.opt_local.formatoptions:remove { "r", "o" } end,
})

-- ──────────────────────────────────────────────────────────── Treesitter ────

-- Treesitter: highlighting, and indent like Helix, for each file type that has a parser
-- pcall: file types without a parser keep Neovim's regex highlighting
-- Indent only where the language has an indent query; elsewhere Neovim's own indent stays
autocmd("FileType", {
  callback = function(args)
    if not pcall(vim.treesitter.start, args.buf) then return end
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if vim.treesitter.query.get(lang, "indents") then vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end,
})

-- ───────────────────────────────────────────────────────── Resize splits ────

-- Terminal resized (e.g. by Niri): share the space equally again between splits, in every tab
-- Neovim's equalalways only does it when a split opens or closes; a split resized by hand goes back to equal too
autocmd("VimResized", {
  callback = function()
    local tab = vim.fn.tabpagenr()
    vim.cmd "tabdo wincmd ="
    vim.cmd("tabnext " .. tab)
  end,
})

-- Snacks explorer opened: it takes its width from the window next to it only, so share the rest equally again
-- (its own width is fixed, so it keeps it; closing it already re-balances by itself)
autocmd("FileType", {
  pattern = "snacks_layout_box",
  callback = function()
    vim.schedule(function() vim.cmd "wincmd =" end)
  end,
})
