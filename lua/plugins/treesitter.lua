return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false, -- Keep it awake on boot
    config = function()
        -- 1. The Modern Installation API you found
        require("nvim-treesitter").install({
            "c",
            "cpp",
            "rust",
            "go",
            "python",
            "lua",
            "java",
            "vim",
            "vimdoc",
            "bash",
            "make",
            "cmake",
            "javascript",
            "typescript",
            "tsx",
            "html",
            "css",
            "embedded_template",
            "sql",
            "json",
            "yaml",
            "markdown",
            "markdown_inline",
        })

        -- 2. The Modern Setup API (No more .configs)
        require("nvim-treesitter").setup({
            auto_install = true,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
            },
            indent = {
                enable = true,
            },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<C-space>",
                    node_incremental = "<C-space>",
                    scope_incremental = false,
                    node_decremental = "<bs>",
                },
            },
        })
    end,
}
