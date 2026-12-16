return {
  {
    "nvim-treesitter/nvim-treesitter",

    opts = {
      -- LazyVim config for treesitter
      indent = { enable = true }, ---@type lazyvim.TSFeat
      highlight = { enable = true }, ---@type lazyvim.TSFeat
      folds = { enable = true }, ---@type lazyvim.TSFeat
      ensure_installed = {
        "bash",
        "c",
        "cpp",
        "diff",
        "html",
        "javascript",
        "jsdoc",
        "json",
        "lua",
        "luadoc",
        "luap",
        "markdown",
        "markdown_inline",
        "printf",
        "python",
        "query",
        "regex",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "xml",
        "yaml",
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    -- Free ]C and [C for Neovim's multicursor jumps.
    -- ]c and [c go back to the builtin diff-change jumps.
    -- A function, because merging an opts table cannot delete keys.
    opts = function(_, opts)
      local keys = opts.move.keys
      keys.goto_next_start["]c"] = nil
      keys.goto_next_end["]C"] = nil
      keys.goto_previous_start["[c"] = nil
      keys.goto_previous_end["[C"] = nil
    end,
  },
}
