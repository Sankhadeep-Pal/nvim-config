return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = true,
            width = 52,
            pane_gap = 10,
            sections = {
                -- Left Column (Pane 1)
                { pane = 1 },
                { section = "header", pane = 1, padding = { 1, 2 } },
                { pane = 1 },
                { section = "keys", gap = 1, padding = 1, pane = 1 },
                {
                    section = "recent_files",
                    icon = " ",
                    title = "Recent Files",
                    indent = 2,
                    padding = 1,
                    pane = 1,
                },

                -- Right Column (Pane 2)
                { pane = 2 },
                {
                    section = "terminal",
                    cmd = "chafa ~/.config/nvim/assets/mimikyu.jpg --format symbols --symbols all --dither fs --size 52x26 --stretch; sleep .1",
                    pane = 2,
                    -- padding = { 2, 2 },
                    height = 26,
                    width = 52,
                },
                -- { section = "startup" },
            },
            preset = {
                header = table.concat({
                    "███████╗  █████╗  ███╗   ██╗ ██╗  ██╗ ██╗  ██╗  ██████╗  ██╗",
                    "██╔════╝ ██╔══██╗ ████╗  ██║ ██║ ██╔╝ ██║  ██║ ██╔═══██╗ ██║",
                    "███████╗ ███████║ ██╔██╗ ██║ █████╔╝  ███████║ ██║   ██║ ██║",
                    "╚════██║ ██╔══██║ ██║╚██╗██║ ██╔═██╗  ██╔══██║ ██║   ██║ ╚═╝",
                    "███████║ ██║  ██║ ██║ ╚████║ ██║  ██╗ ██║  ██║ ╚██████╔╝ ██╗",
                    "╚══════╝ ╚═╝  ╚═╝ ╚═╝  ╚═══╝ ╚═╝  ╚═╝ ╚═╝  ╚═╝  ╚═════╝  ╚═╝",
                }, "\n"),
                keys = {
                    { icon = "󰉋 ", key = "e", desc = "File Explorer", action = ":Oil" },
                    { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
                    {
                        icon = "󰞍 ",
                        key = "t",
                        desc = "Terminal",
                        action = function()
                            require("lazy").load({ plugins = { "toggleterm.nvim" } })
                            vim.cmd("ToggleTerm")
                        end,
                    },
                    { icon = "󰒲 ", key = "l", desc = "Lazy Plugins", action = ":Lazy" },
                    { icon = "󰣪 ", key = "m", desc = "Mason Tools", action = ":Mason" },
                    { icon = " ", key = "q", desc = "Quit Neovim", action = ":qa" },
                },
            },
        },
    },
}
