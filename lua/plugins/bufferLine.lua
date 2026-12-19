return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "echasnovski/mini.icons" },
    event = "VeryLazy",
    keys = {
        { "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
        { "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous Buffer" },
        { "<leader>x", "<cmd>bdelete<cr>", desc = "Close Current Buffer" },
    },
    opts = {
        options = {
            mode = "buffers",
            separator_style = "thin",
            always_show_bufferline = false,

            -- Hide location list / quickfix buffers, keep normal [No Name] buffers
            custom_filter = function(buf_number)
                local bo = vim.bo[buf_number]
                if bo.buftype == "quickfix" then
                    return false
                end
                return true
            end,

            -- Buffer Tab Close Icons
            show_buffer_close_icons = true,
            show_close_icon = true,
            close_icon = "✕ ",
            buffer_close_icon = "✕",
            modified_icon = "●",

            -- Mouse click actions
            close_command = "bdelete! %d", -- Click '✕' to close
            right_mouse_command = "bdelete! %d", -- Right-click tab to close
            left_mouse_command = "buffer %d", -- Left-click tab to switch

            diagnostics = { "nvim_lsp" },
            diagnostics_indicator = function(count, level, diagnostics_dict, context)
                local icon = level:match("error") and " " or " "
                return " " .. icon .. count
            end,
            offsets = {
                {
                    filetype = "oil",
                    text = "File Explorer",
                    text_align = "left",
                    separator = true,
                },
            },
            custom_areas = {
                right = function()
                    local result = {}
                    local seve = vim.diagnostic.severity
                    local error = #vim.diagnostic.get(0, { severity = seve.ERROR })
                    local warning = #vim.diagnostic.get(0, { severity = seve.WARN })
                    local info = #vim.diagnostic.get(0, { severity = seve.INFO })
                    local hint = #vim.diagnostic.get(0, { severity = seve.HINT })

                    if error ~= 0 then
                        table.insert(result, { text = "  " .. error, link = "DiagnosticError" })
                    end

                    if warning ~= 0 then
                        table.insert(result, { text = "  " .. warning, link = "DiagnosticWarn" })
                    end

                    if hint ~= 0 then
                        table.insert(result, { text = "  " .. hint, link = "DiagnosticHint" })
                    end

                    if info ~= 0 then
                        table.insert(result, { text = "  " .. info, link = "DiagnosticInfo" })
                    end
                    return result
                end,
            },
        },
    },
    config = function(_, opts)
        require("bufferline").setup(opts)

        local function sync_tabline_visibility()
            if vim.fn.tabpagenr("$") > 1 then
                vim.opt.showtabline = 2
                return
            end

            local real_buffers = vim.tbl_filter(function(buf)
                return vim.bo[buf].buflisted and vim.bo[buf].buftype ~= "quickfix"
            end, vim.api.nvim_list_bufs())

            vim.opt.showtabline = (#real_buffers > 1) and 2 or 0
        end

        local group = vim.api.nvim_create_augroup("BufferlineRealCount", { clear = true })
        vim.api.nvim_create_autocmd("FileType", {
            group = group,
            pattern = "qf",
            callback = function(ev)
                vim.bo[ev.buf].buflisted = false
                vim.schedule(sync_tabline_visibility)
            end,
        })
        vim.api.nvim_create_autocmd({ "BufAdd", "BufDelete", "BufEnter", "TabNew", "TabClosed" }, {
            group = group,
            callback = function()
                vim.schedule(sync_tabline_visibility)
            end,
        })

        vim.schedule(sync_tabline_visibility)
    end,
}
