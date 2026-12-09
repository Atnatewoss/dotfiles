-- Parser install (needs a C compiler and tree-sitter CLI on PATH).
local ok, ts = pcall(require, "nvim-treesitter")
if ok and vim.fn.executable("tree-sitter") == 1 then
  ts.install({
    "c", "cpp",
    "python",
    "javascript", "typescript", "tsx",
    "rust",
    "c_sharp",
    "commonlisp",
    "lua", "vim", "vimdoc", "query",
    "markdown", "markdown_inline",
  })
end

-- Start highlighting for any filetype with a parser.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_ts_start", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
