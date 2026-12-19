return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "catppuccin/nvim",
            "echasnovski/mini.icons",
        },
        config = function()
            local function macro_recording()
                local reg = vim.fn.reg_recording()
                if reg == "" then
                    return ""
                end
                return "● REC @" .. reg
            end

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
                        {
                            macro_recording,
                            color = { fg = "#1e1e2e", bg = "#f38ba8", gui = "bold" },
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

            -- Refresh lualine immediately when macro recording starts or stops
            vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
                callback = function()
                    vim.schedule(function()
                        require("lualine").refresh()
                    end)
                end,
            })
        end,
    },
    {
        "mawkler/modicator.nvim",
        event = "ModeChanged",
        dependencies = "catppuccin/nvim",
        init = function()
            vim.o.cursorline = true
            vim.o.number = true
            vim.o.termguicolors = true
        end,
        opts = {
            show_warnings = true,
        },
    },
}
