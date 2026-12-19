return {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {
        progress = {
            ignore = {
                -- Filter out jdtls keystroke spam
                function(msg)
                    if msg.lsp_client.name == "jdtls" then
                        return msg.title == "Validate documents" or msg.title == "Publish Diagnostics"
                    end
                    return false
                end,
            },
            display = {
                done_icon = "✔",
            },
        },
        notification = {
            window = {
                winblend = 0,
            },
        },
    },
}
