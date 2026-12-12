return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "catppuccin/nvim",
            "echasnovski/mini.icons",
        },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "catppuccin-nvim",
                    component_separators = { left = "", right = "" },
                    section_separators = { left = "", right = "" },
                    globalstatus = true,
                    disabled_filetypes = {
                        statusline = { "lazy", "mason", "oil", "snacks_dashboard", "harpoon", "toggleterm" },
                    },
                },
                sections = {
                    lualine_a = { { "mode" } },
                    lualine_b = {
                        { "branch" },
                        {
                            "diff",
                            symbols = { added = "+", modified = "~", removed = "-" },
                        },
                    },
                    lualine_c = {
                        {
                            "filename",
                            file_status = true,
                            path = 1,
                        },
                    },
                    lualine_x = {
                        {
                            "diagnostics",
                            sources = { "nvim_diagnostic" },
                            symbols = { error = "E:", warn = "W:", info = "I:", hint = "H:" },
                        },
                        {
                            function()
                                local clients = vim.lsp.get_clients({ bufnr = 0 })
                                if #clients == 0 then
                                    return ""
                                end

                                local names = {}
                                for _, client in ipairs(clients) do
                                    table.insert(names, client.name)
                                end
                                return "⚙ " .. table.concat(names, ", ")
                            end,
                        },
                        { "filetype" },
                    },
                    lualine_y = {
                        { "searchcount" },
                        { "progress" },
                    },
                    lualine_z = {
                        { "selectioncount" },
                        { "location" },
                    },
                },
            })
        end,
    },
    {
        "mawkler/modicator.nvim",
        dependencies = "catppuccin/nvim", -- Add your colorscheme plugin here
        init = function()
            -- These are required for Modicator to work
            vim.o.cursorline = true
            vim.o.number = true
            vim.o.termguicolors = true
        end,
        opts = {
            -- Warn if any required option above is missing. May emit false positives
            -- if some other plugin modifies them, which in that case you can just
            -- ignore. Feel free to remove this line after you've gotten Modicator to
            -- work properly.
            show_warnings = true,
        },
    },
}
