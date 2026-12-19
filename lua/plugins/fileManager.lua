return {
    {
        "stevearc/oil.nvim",
        ---@module 'oil'
        --@type oil.SetupOpts
        ---@diagnostic disable-next-line: assign-type-mismatch
        cmd = "Oil",
        keys = {
            { "<leader>e", "<cmd>Oil<CR>", desc = "Open Oil File Explorer" },
            { "<leader>E", "<cmd>Oil --float<CR>", desc = "Open Oil Floating Explorer" },
        },
        init = function()
            if vim.fn.argc(-1) == 1 then
                local arg = vim.fn.argv(0)
                if arg and vim.fn.isdirectory(arg) == 1 then
                    require("lazy").load({ plugins = { "oil.nvim" } })
                end
            end

            vim.api.nvim_create_autocmd("BufEnter", {
                group = vim.api.nvim_create_augroup("OilLazyDir", { clear = true }),
                callback = function(ev)
                    local name = vim.api.nvim_buf_get_name(ev.buf)
                    if name ~= "" and vim.fn.isdirectory(name) == 1 then
                        require("lazy").load({ plugins = { "oil.nvim" } })
                    end
                end,
            })
        end,
        dependencies = { { "nvim-mini/mini.icons", opts = {} } },
        config = function()
            require("oil").setup({
                default_file_explorer = true,
                columns = {
                    "icon",
                    { "permissions", align = "center" },
                    { "size", align = "right" },
                    "mtime",
                },
                buf_options = {
                    buflisted = false,
                    bufhidden = "hide",
                },
                win_options = {
                    wrap = false,
                    signcolumn = "auto:2",
                    cursorcolumn = false,
                    foldcolumn = "0",
                    spell = false,
                    list = false,
                    conceallevel = 3,
                    concealcursor = "nvic",
                },
                delete_to_trash = true,
                skip_confirm_for_simple_edits = true,
                prompt_save_on_select_new_entry = false,
                cleanup_delay_ms = 2000,
                lsp_file_methods = {
                    enabled = true,
                    timeout_ms = 1000,
                    autosave_changes = false,
                },
                constrain_cursor = "editable",
                watch_for_changes = true,
                keymaps = {
                    ["g?"] = { "actions.show_help", mode = "n" },
                    ["<CR>"] = "actions.select",
                    ["<C-s>"] = { "actions.select", opts = { vertical = true } },
                    ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
                    ["<C-t>"] = { "actions.select", opts = { tab = true } },
                    ["<C-p>"] = "actions.preview",
                    ["<C-c>"] = { "actions.close", mode = "n" },
                    ["<C-l>"] = "actions.refresh",
                    ["-"] = { "actions.parent", mode = "n" },
                    ["_"] = { "actions.open_cwd", mode = "n" },
                    ["`"] = { "actions.cd", mode = "n" },
                    ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
                    ["gs"] = { "actions.change_sort", mode = "n" },
                    ["gx"] = "actions.open_external",
                    ["<leader>."] = { "actions.toggle_hidden", mode = "n" },
                    ["g\\"] = { "actions.toggle_trash", mode = "n" },
                },
                use_default_keymaps = true,
                view_options = {
                    show_hidden = false,
                    is_hidden_file = function(name, _)
                        return name:match("^%.") ~= nil
                    end,
                    is_always_hidden = function(_, _)
                        return false
                    end,
                    natural_order = "fast",
                    case_insensitive = false,
                    sort = {
                        { "type", "asc" },
                        { "name", "asc" },
                    },
                    highlight_filename = function(_, _, _, _)
                        return nil
                    end,
                },
                extra_scp_args = {},
                extra_s3_args = {},
                git = {
                    add = function(_)
                        return false
                    end,
                    mv = function(_, _)
                        return false
                    end,
                    rm = function(_)
                        return false
                    end,
                },
                float = {
                    padding = 2,
                    max_width = 0,
                    max_height = 0,
                    border = nil,
                    win_options = {
                        winblend = 0,
                    },
                    get_win_title = nil,
                    preview_split = "auto",
                    override = function(conf)
                        return conf
                    end,
                },
                preview_win = {
                    update_on_cursor_moved = true,
                    preview_method = "fast_scratch",
                    disable_preview = function(_)
                        return false
                    end,
                    win_options = {},
                },
                confirmation = {
                    max_width = 0.9,
                    min_width = { 40, 0.4 },
                    width = nil,
                    max_height = 0.9,
                    min_height = { 5, 0.1 },
                    height = nil,
                    border = nil,
                    win_options = {
                        winblend = 0,
                    },
                },
                progress = {
                    max_width = 0.9,
                    min_width = { 40, 0.4 },
                    width = nil,
                    max_height = { 10, 0.9 },
                    min_height = { 5, 0.1 },
                    height = nil,
                    border = nil,
                    minimized_border = "none",
                    win_options = {
                        winblend = 0,
                    },
                },
                ssh = {
                    border = nil,
                },
                keymaps_help = {
                    border = nil,
                },
            })
        end,
    },
    {
        "refractalize/oil-git-status.nvim",
        dependencies = { "stevearc/oil.nvim" },
        ft = "oil",
        config = true,
    },
}
