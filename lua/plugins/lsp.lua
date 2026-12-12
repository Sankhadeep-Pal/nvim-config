return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "williamboman/mason.nvim",
    },
    config = function()
        local has_blink, blink = pcall(require, "blink.cmp")
        local capabilities = has_blink and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

        local function trim_empty_lines(lines)
            local start_idx = 1
            local end_idx = #lines

            while start_idx <= end_idx and vim.trim(lines[start_idx] or "") == "" do
                start_idx = start_idx + 1
            end

            while end_idx >= start_idx and vim.trim(lines[end_idx] or "") == "" do
                end_idx = end_idx - 1
            end

            local trimmed = {}
            for i = start_idx, end_idx do
                table.insert(trimmed, lines[i])
            end
            return trimmed
        end

        vim.diagnostic.config({
            float = {
                focusable = false,
                close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
                source = true,
                prefix = " ",
                scope = "cursor",
                border = "rounded",
            },
        })

        vim.lsp.handlers["textDocument/publishDiagnostics"] = function(err, result, ctx)
            if result and result.diagnostics then
                local filtered = {}
                for _, d in ipairs(result.diagnostics) do
                    if not (d.message and string.find(d.message, "is a non-project file", 1, true)) then
                        table.insert(filtered, d)
                    end
                end
                result.diagnostics = filtered
            end

            vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx)
        end

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
            callback = function(ev)
                local map = function(keys, func, desc)
                    vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = "LSP: " .. desc })
                end

                -- Navigation & Definitions
                map("gd", vim.lsp.buf.definition, "Go to Definition")
                map("gD", vim.lsp.buf.declaration, "Go to Declaration")
                map("gi", vim.lsp.buf.implementation, "Go to Implementation")
                map("gr", vim.lsp.buf.references, "Find References")
                map("K", function()
                    vim.lsp.buf.hover({ border = "rounded" })
                end, "Hover Documentation")

                -- Actions & Diagnostics
                map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
                map("<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
                map("[d", function()
                    vim.diagnostic.jump({ count = -1, float = true })
                end, "Previous Diagnostic")
                map("]d", function()
                    vim.diagnostic.jump({ count = 1, float = true })
                end, "Next Diagnostic")

                -- Automatically show diagnostics or hover docs on CursorHold
                vim.api.nvim_create_autocmd("CursorHold", {
                    buffer = ev.buf,
                    callback = function()
                        local line = vim.api.nvim_win_get_cursor(0)[1] - 1
                        local diagnostics = vim.diagnostic.get(ev.buf, { lnum = line })

                        if #diagnostics > 0 then
                            vim.diagnostic.open_float(nil, {
                                focusable = false,
                                close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
                                source = "always",
                                prefix = " ",
                                scope = "cursor",
                                border = "rounded",
                            })
                        elseif vim.bo[ev.buf].filetype ~= "lua" then
                            local clients = vim.lsp.get_clients({ bufnr = ev.buf })
                            if #clients == 0 then
                                return
                            end

                            local offset_encoding = clients[1].offset_encoding
                            local params = vim.lsp.util.make_position_params(0, offset_encoding)

                            vim.lsp.buf_request(ev.buf, "textDocument/hover", params, function(err, result, ctx)
                                if err or not (result and result.contents) then
                                    return
                                end

                                local markdown_lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
                                markdown_lines = trim_empty_lines(markdown_lines)

                                if #markdown_lines == 0 then
                                    return
                                end

                                vim.lsp.util.open_floating_preview(markdown_lines, "markdown", {
                                    border = "rounded",
                                    focus_id = ctx and ctx.method or "textDocument/hover",
                                })
                            end)
                        end
                    end,
                })

                -- Automatically show signature help in Insert mode
                vim.api.nvim_create_autocmd("CursorHoldI", {
                    buffer = ev.buf,
                    callback = function()
                        pcall(vim.lsp.buf.signature_help, { border = "rounded" })
                    end,
                })
            end,
        })

        local jdtls_bin = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
        local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
        local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls-workspace/" .. project_name

        local servers = {
            jdtls = {
                cmd = { jdtls_bin, "-data", workspace_dir },
                filetypes = { "java" },
                root_markers = { "gradlew", ".git", "mvnw", "pom.xml", "build.gradle" },
            },
            clangd = {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=never",
                    "--completion-style=detailed",
                },
                filetypes = { "c", "cpp", "objc", "objcpp" },
            },
            rust_analyzer = {},
            gopls = {},
            ts_ls = {},
            html = {},
            cssls = {},
            sqlls = {},
            lua_ls = {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = {
                            checkThirdParty = false,
                            library = { vim.env.VIMRUNTIME },
                        },
                    },
                },
            },
        }

        for server, config in pairs(servers) do
            config.capabilities = capabilities

            if vim.lsp.config and vim.lsp.enable then
                vim.lsp.config(server, config)
                vim.lsp.enable(server)
            else
                require("lspconfig")[server].setup(config)
            end
        end
    end,
}
