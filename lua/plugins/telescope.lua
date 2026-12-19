return {
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        cmd = "Telescope",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
            { "nvim-telescope/telescope-frecency.nvim", version = "*" },
        },
        keys = {
            {
                "<leader>ff",
                function()
                    require("telescope.builtin").find_files()
                end,
                desc = "Telescope find files",
            },
            {
                "<leader>fg",
                function()
                    require("telescope.builtin").live_grep()
                end,
                desc = "Telescope live grep",
            },
            {
                "<leader>fb",
                function()
                    require("telescope.builtin").buffers()
                end,
                desc = "Telescope buffers",
            },
            -- Search for the string currently under your cursor project-wide
            -- (Incredible for tracing a macro or variable across a C codebase)
            {
                "<leader>fw",
                function()
                    require("telescope.builtin").grep_string()
                end,
                desc = "Telescope grep word under cursor",
            },
            -- Find recently opened files
            -- (Great when you accidentally close a driver file and need it back instantly)
            {
                "<leader>fr",
                function()
                    require("telescope.builtin").oldfiles()
                end,
                desc = "Telescope recent files",
            },
            -- Fuzzy search text strictly inside your current open file
            {
                "<leader>fz",
                function()
                    require("telescope.builtin").current_buffer_fuzzy_find()
                end,
                desc = "Telescope current buffer",
            },
            {
                "<leader>fh",
                function()
                    require("telescope.builtin").help_tags()
                end,
                desc = "Telescope help tags",
            },
        },
        config = function()
            local telescope = require("telescope")
            telescope.setup({})
            telescope.load_extension("fzf")
            telescope.load_extension("frecency")
        end,
    },
}
