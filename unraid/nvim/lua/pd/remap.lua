local map = vim.keymap.set

-- find
map("n", "<leader>ff",  function() Snacks.picker.files() end,           { desc = "Find files" })
map("n", "<leader>fg",  function() Snacks.picker.grep() end,            { desc = "Live grep (needs rg)" })
map("n", "<leader>fas", function() Snacks.picker.grep() end,            { desc = "Live grep (needs rg)" })
map("n", "<leader>fs",  function() Snacks.picker.grep({ dirs = { vim.fn.expand("%:p:h") } }) end, { desc = "Grep in current file dir" })
map("n", "<leader>fb",  function() Snacks.picker.buffers() end,         { desc = "Buffers" })
map("n", "<leader>fh",  function() Snacks.picker.help() end,            { desc = "Help tags" })
map("n", "<leader>fr",  function() Snacks.picker.command_history() end, { desc = "Command history" })
map("n", "<leader>fc",  function() Snacks.picker.commands() end,        { desc = "Commands" })
map("n", "<leader>t",   function() Snacks.explorer() end,               { desc = "File explorer" })
map("n", "<leader>ft",  function() Snacks.explorer() end,               { desc = "File explorer" })

-- Unraid: jump straight to the places worth editing
map("n", "<leader>ua", function() Snacks.picker.files({ cwd = "/mnt/user/appdata/homepage" }) end, { desc = "Homepage config" })
map("n", "<leader>ub", function() Snacks.picker.files({ cwd = "/boot/config" }) end,               { desc = "Boot config" })

-- terminal
map("n", "<leader>nt", function() Snacks.terminal(nil, { cwd = vim.fn.expand("%:p:h") }) end, { desc = "Terminal (current dir)" })
map({ "n", "v", "i", "t" }, "<F5>", function() Snacks.terminal.toggle() end,                  { desc = "Toggle terminal" })

-- QoL
map("i", "jk", "<Esc>")
map("n", "<leader>o", "o<Esc>k")
map("n", "<leader>O", "O<Esc>j")
map({ "n", "v" }, "j", "gj")
map({ "n", "v" }, "k", "gk")
map("n", "J", "mzJ`z")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")
map("n", "Q", "<nop>")
map("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- buffers and windows
map("n", "<leader>ss", vim.cmd.write)
map("n", "<leader>bc", ":bd<CR>", { desc = "Close buffer" })
map("n", "<leader>w", "<C-w>")
map("n", "<leader>q", vim.cmd.close)
for _, k in ipairs({ "h", "j", "k", "l" }) do
    map({ "n", "t" }, "<C-" .. k .. ">", function() vim.cmd("wincmd " .. k) end)
end

-- registers
map("x", "<leader>p", [["_dP]])
map({ "n", "v" }, "<leader>y", [["+y]])
map("n", "<leader>Y", [["+Y]])
map({ "n", "v" }, "<leader>d", [["_d]])

-- comments
map("n", "<leader>cc", "gcc", { remap = true })
map("v", "<leader>cc", "gc", { remap = true })
