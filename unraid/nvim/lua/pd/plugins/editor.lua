return {
    "tpope/vim-repeat",
    { "echasnovski/mini.pairs", version = "*", opts = {} },
    {
        "kylechui/nvim-surround",
        version = "*",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({})
            vim.keymap.set("x", "Z", "<Plug>(nvim-surround-visual)", { desc = "Surround visual" })
            vim.keymap.set("x", "gZ", "<Plug>(nvim-surround-visual-line)", { desc = "Surround visual line" })
        end,
    },
    {
        url = "https://codeberg.org/andyg/leap.nvim.git",
        config = function()
            vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap)")
            vim.keymap.set({ "n", "x", "o" }, "S", "<Plug>(leap-from-window)")
            require("leap").opts.equivalence_classes = { " \t\r\n", "([{", ")]}", "'\"`" }
        end,
    },
}
