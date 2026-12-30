vim.o.fileformats = "unix,dos"

vim.opt.guicursor = ""
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes"
vim.opt.fillchars = { eob = " " }
vim.opt.scrolloff = 8
vim.opt.termguicolors = true
vim.opt.updatetime = 50

-- 2 spaces: nearly everything edited here is YAML
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- wrap on screen only; textwidth = 0 never inserts line breaks into config files
vim.opt.textwidth = 0
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Undo history goes to stdpath("state"), i.e. the SSD. /root is in RAM.
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true

-- <leader>y copies to the Mac clipboard over SSH (OSC 52).
-- Pasting stays local, because many terminals block or prompt for clipboard reads.
local osc52 = require("vim.ui.clipboard.osc52")
local function paste()
    return { vim.fn.split(vim.fn.getreg('"'), "\n", 1), vim.fn.getregtype('"') }
end
vim.g.clipboard = {
    name = "osc52-copy",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
}

-- Unraid files Neovim doesn't recognise
vim.filetype.add({
    extension = { plg = "xml", page = "php" },
    filename = { ["/boot/config/go"] = "sh" },
})
