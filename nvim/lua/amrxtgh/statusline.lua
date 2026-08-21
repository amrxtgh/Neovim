local M = {}

-- Define highlights for the statusline using elflord_custom colors
local colors = {
    bg = "#061a1a",
    bg_alt = "#082323",
    bg_soft = "#0d2c2c",
    fg = "#8ffcff",
    fg_dim = "#60c8cb",
    cyan = "#8ffcff",
    cyan_bright = "#b9ffff",
    red = "#ff6b6b",
    orange = "#ffb86c",
    yellow = "#f1fa8c",
    green = "#7ee787",
    purple = "#c792ea",
    muted = "#4d7070",
}

vim.api.nvim_set_hl(0, "StModeNormal", { fg = colors.cyan, bg = colors.bg_soft, bold = true })
vim.api.nvim_set_hl(0, "StModeInsert", { fg = colors.green, bg = colors.bg_soft, bold = true })
vim.api.nvim_set_hl(0, "StModeVisual", { fg = colors.purple, bg = colors.bg_soft, bold = true })
vim.api.nvim_set_hl(0, "StModeReplace", { fg = colors.red, bg = colors.bg_soft, bold = true })
vim.api.nvim_set_hl(0, "StModeCommand", { fg = colors.orange, bg = colors.bg_soft, bold = true })
vim.api.nvim_set_hl(0, "StMiddle", { fg = colors.fg_dim, bg = colors.bg_alt })
vim.api.nvim_set_hl(0, "StRight", { fg = colors.fg_dim, bg = colors.bg_soft })
vim.api.nvim_set_hl(0, "StError", { fg = colors.red, bg = colors.bg_soft, bold = true })

local modes = {
    ["n"] = { "NORMAL", "StModeNormal" },
    ["no"] = { "O-PENDING", "StModeNormal" },
    ["nov"] = { "O-PENDING", "StModeNormal" },
    ["noV"] = { "O-PENDING", "StModeNormal" },
    ["no\22"] = { "O-PENDING", "StModeNormal" },
    ["niI"] = { "NORMAL", "StModeNormal" },
    ["niR"] = { "NORMAL", "StModeNormal" },
    ["niV"] = { "NORMAL", "StModeNormal" },
    ["nt"] = { "NORMAL", "StModeNormal" },
    ["v"] = { "VISUAL", "StModeVisual" },
    ["vs"] = { "VISUAL", "StModeVisual" },
    ["V"] = { "V-LINE", "StModeVisual" },
    ["Vs"] = { "V-LINE", "StModeVisual" },
    ["\22"] = { "V-BLOCK", "StModeVisual" },
    ["\22s"] = { "V-BLOCK", "StModeVisual" },
    ["s"] = { "SELECT", "StModeVisual" },
    ["S"] = { "S-LINE", "StModeVisual" },
    ["\19"] = { "S-BLOCK", "StModeVisual" },
    ["i"] = { "INSERT", "StModeInsert" },
    ["ic"] = { "INSERT", "StModeInsert" },
    ["ix"] = { "INSERT", "StModeInsert" },
    ["R"] = { "REPLACE", "StModeReplace" },
    ["Rc"] = { "REPLACE", "StModeReplace" },
    ["Rx"] = { "REPLACE", "StModeReplace" },
    ["Rv"] = { "V-REPLACE", "StModeReplace" },
    ["Rvc"] = { "V-REPLACE", "StModeReplace" },
    ["Rvx"] = { "V-REPLACE", "StModeReplace" },
    ["c"] = { "COMMAND", "StModeCommand" },
    ["cv"] = { "EX", "StModeCommand" },
    ["ce"] = { "EX", "StModeCommand" },
    ["r"] = { "REPLACE", "StModeReplace" },
    ["rm"] = { "MORE", "StModeNormal" },
    ["r?"] = { "CONFIRM", "StModeNormal" },
    ["!"] = { "SHELL", "StModeNormal" },
    ["t"] = { "TERMINAL", "StModeNormal" },
}

local function get_mode()
    local current_mode = vim.api.nvim_get_mode().mode
    local mode_data = modes[current_mode] or { "UNKNOWN", "StModeNormal" }
    return string.format("%%#%s# %s ", mode_data[2], mode_data[1])
end

local function get_filename()
    local file = vim.fn.expand("%:t")
    if file == "" then
        return " [No Name] "
    end
    local modified = vim.bo.modified and " [+] " or " "
    local readonly = vim.bo.readonly and " [RO] " or ""
    return string.format("%%#StRight# %s%s%s", readonly, file, modified)
end

local function get_fileinfo()
    local filetype = vim.bo.filetype
    if filetype == "" then
        filetype = "none"
    end
    return string.format("%%#StRight# %s | %s ", filetype, vim.bo.fileencoding or "utf-8")
end

local function get_position()
    return "%#StRight# %l:%c %P "
end

function _G.ElflordStatusline()
    return table.concat({
        get_mode(),
        get_filename(),
        "%#StMiddle#%=", -- Right align the rest
        get_fileinfo(),
        get_position(),
    })
end

vim.opt.statusline = "%!v:lua.ElflordStatusline()"

-- Make sure statusline is always shown
vim.opt.laststatus = 2

return M
