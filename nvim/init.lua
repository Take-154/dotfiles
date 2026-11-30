
-- ========================================
-- ローカル設定の読み込み
-- ========================================
local config_dir = vim.fn.stdpath("config") .. "/local"

for _, file in ipairs(vim.fn.glob(config_dir .. "/*.lua", false, true)) do
    dofile(file)
end

-- ========================================
-- 表示・テーマ
-- ========================================
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

require("vscode").setup({
    transparent = true,
    italic_comments = false,
})

vim.cmd.colorscheme("vscode")

-- 空白文字を可視化
vim.opt.list = true

vim.opt.listchars = {
    tab = "→ ",
    space = "·",
    trail = "·",
    extends = "›",
    precedes = "‹",
    nbsp = "␣",
}

vim.api.nvim_set_hl(0, "Whitespace", {
    fg = "#3F3F3E",
})

-- ステータスラインを右寄せ・背景透過
local mode_names = {
    n = "NORMAL",
    i = "INSERT",
    v = "VISUAL",
    V = "V-LINE",
    ["\22"] = "V-BLOCK",
    R = "REPLACE",
    c = "COMMAND",
}

function _G.statusline_mode()
    local mode = vim.api.nvim_get_mode().mode
    if mode == "n" then
        return ""
    end
    local name = mode_names[mode] or mode
    return "-- " .. name .. " --"
end

vim.opt.showmode = false
vim.opt.laststatus = 3
vim.opt.cmdheight = 0

vim.opt.statusline = "%{v:lua.statusline_mode()}%=%t %m %l,%c %P"

vim.api.nvim_set_hl(0, "StatusLine", {
    bg = "NONE",
})
vim.api.nvim_set_hl(0, "StatusLineNC", {
    bg = "NONE",
})

-- ========================================
-- 編集
-- ========================================
vim.opt.virtualedit = "block"

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true

-- ========================================
-- クリップボード
-- ========================================

vim.opt.clipboard = "unnamedplus"

-- ========================================
-- 検索
-- ========================================
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- ========================================
-- 補完（Neovim 0.12以降）
-- ========================================
if vim.fn.has("nvim-0.12") == 1 then
    vim.opt.autocomplete = true
    vim.opt.autocompletedelay = 150
end

vim.opt.complete = ".,w,b"
vim.opt.completeopt = { "menuone", "noinsert" }
if vim.fn.has("nvim-0.10") == 1 then
    vim.opt.completeopt:append("popup")
end

-- ========================================
-- ベル・通知
-- ========================================
vim.opt.errorbells = false
vim.opt.visualbell = false
vim.opt.belloff = "all"

