return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        bigfile      = { enabled = true },
        quickfile    = { enabled = true },
        input        = { enabled = true },
        notifier     = { enabled = true },
        statuscolumn = { enabled = true },
        indent       = { enabled = true, scope = { enabled = false } },
        explorer     = { enabled = true },
        picker       = {
            enabled = true,
            sources = { explorer = { hidden = true, ignored = true }, files = { hidden = true } },
        },
        terminal     = { win = { position = "float", height = 0.85, width = 0.85 } },
    },
}
