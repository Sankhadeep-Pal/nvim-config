-- Auto-save on idle and mode exit (triggers Conform format-on-save automatically)
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI", "InsertLeave", "FocusLost", "BufLeave" }, {
    group = vim.api.nvim_create_augroup("AutoSave", { clear = true }),
    pattern = "*",
    callback = function()
        if vim.bo.modified and not vim.bo.readonly and vim.fn.expand("%") ~= "" and vim.bo.buftype == "" then
            vim.cmd("silent! write")
        end
    end,
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "c",
        "cpp",
        "rust",
        "go",
        "lua",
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
        "java",
    },
    callback = function()
        vim.treesitter.start()
    end,
})
