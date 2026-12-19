return {
    "m4xshen/smartcolumn.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
    config = {
        colorcolumn = { "80", "120" },
        disabled_filetypes = {
            "help",
            "text",
            "markdown",
            "oil",
            "lazy",
            "mason",
            "snacks_dashboard",
            "harpoon",
            "toggleterm",
        },
        custom_colorcolumn = {},
        scope = "file",
        editorconfig = true,
    },
}
