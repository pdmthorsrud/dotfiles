-- ctrl+h/j/k/l: move between Neovim splits first; at the edge hand off to
-- `aerospace focus left|down|up|right`. No-op handoff when aerospace is absent
-- (e.g. nvim over ssh).
local M = {}

local dir_name = { h = "left", j = "down", k = "up", l = "right" }

local function is_floating(win)
    return vim.api.nvim_win_get_config(win).relative ~= ""
end

function M.navigate(key)
    local win = vim.api.nvim_get_current_win()
    vim.cmd("wincmd " .. key)
    if vim.api.nvim_get_current_win() ~= win then
        -- moved inside nvim; leave terminal-mode unless we landed in a terminal
        if vim.fn.mode() == "t" and vim.bo.buftype ~= "terminal" then
            vim.cmd.stopinsert()
        end
        return
    end
    -- At the edge. A floating window is not part of the tiled layout: stay put.
    if is_floating(win) or vim.fn.executable("aerospace") ~= 1 then
        return
    end
    vim.system({ "aerospace", "focus", dir_name[key] }) -- async, fire and forget
end

for key in pairs(dir_name) do
    local lhs = "<C-" .. key .. ">"
    vim.keymap.set({ "n", "t" }, lhs, function() M.navigate(key) end,
        { desc = "Focus " .. dir_name[key] .. " (nvim split, then AeroSpace)" })
end

return M
