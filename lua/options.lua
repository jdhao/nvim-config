---@diagnostic disable: assign-type-mismatch,param-type-mismatch
local utils = require("utils")
local symbol_icon = require("symbol_icon")

local fn = vim.fn

-- Change fillchars for folding, vertical split, end of buffer, and message separator
vim.o.fillchars = symbol_icon.fillchars

-- Split window below/right when creating horizontal/vertical windows
vim.o.splitbelow = true
vim.o.splitright = true

-- Avoid the flickering when splitting window horizontal
vim.o.splitkeep = "screen"

-- Time in milliseconds to wait for a mapped sequence to complete,
-- see https://unix.stackexchange.com/q/36882/221410 for more info
vim.o.timeoutlen = 500

vim.o.updatetime = 500 -- For CursorHold events

-- Clipboard settings, always use clipboard for all delete, yank, change, put
-- operation, see https://stackoverflow.com/q/30691466/6064933
if fn["provider#clipboard#Executable"]() ~= "" then
  vim.opt.clipboard:append("unnamedplus")
end

-- Disable creating swapfiles, see https://stackoverflow.com/q/821902/6064933
vim.o.swapfile = false

-- Ignore certain files and folders when globbing
vim.opt.wildignore:append {
  "*.o",
  "*.obj",
  "*.dylib",
  "*.bin",
  "*.dll",
  "*.exe",
  "*/.git/*",
  "*/.svn/*",
  "*/__pycache__/*",
  "*/build/**",
  "*.jpg",
  "*.png",
  "*.jpeg",
  "*.bmp",
  "*.gif",
  "*.tiff",
  "*.svg",
  "*.ico",
  "*.pyc",
  "*.pkl",
  "*.DS_Store",
  "*.aux",
  "*.bbl",
  "*.blg",
  "*.brf",
  "*.fls",
  "*.fdb_latexmk",
  "*.synctex.gz",
  "*.xdv",
}
vim.o.wildignorecase = true -- Ignore file and dir name cases in cmd-completion

-- Set up backup directory
vim.g.backupdir = fn.stdpath("data") .. "/backup//"
vim.o.backupdir = vim.g.backupdir

-- Skip backup for patterns in option wildignore
vim.o.backupskip = vim.o.wildignore
vim.o.backup = true -- Create backup for files
vim.o.backupcopy = "yes" -- Copy the original file to backupdir and overwrite it

-- General tab settings
vim.o.tabstop = 2 -- Number of visual spaces per TAB
vim.o.softtabstop = 2 -- Number of spaces in tab when editing
vim.o.shiftwidth = 2 -- Number of spaces to use for autoindent
vim.o.expandtab = true -- Expand tab to spaces so that tabs are spaces

-- Set matching pairs of characters and highlight matching brackets
vim.opt.matchpairs:append {
  "<:>",
  "「:」",
  "『:』",
  "【:】",
  '":"',
  "':'",
  "《:》",
}

-- Show line number and relative line number
vim.o.number = true
vim.o.relativenumber = true

-- Ignore case in general, but become case-sensitive when uppercase is present
vim.o.ignorecase = true
vim.o.smartcase = true

-- File and script encoding settings for vim
vim.o.fileencoding = "utf-8"
vim.o.fileencodings = {
  "ucs-bom",
  "utf-8",
  "cp936",
  "gb18030",
  "big5",
  "euc-jp",
  "euc-kr",
  "latin1",
}

-- Break line at predefined characters
vim.o.linebreak = true
-- Character to show before the lines that have been soft-wrapped
vim.o.showbreak = "↪"

-- List all matches and complete till longest common string
vim.o.wildmode = "list:longest"

-- Minimum lines to keep above and below cursor when scrolling down/up
vim.o.scrolloff = 5

-- Use mouse to select and resize windows, etc.
vim.o.mouse = "n"
vim.o.mousemodel = "popup" -- Set the behaviour of mouse
vim.o.mousescroll = { "ver:1", "hor:0" }

-- Disable showing current mode on command line since statusline plugins can show it.
vim.o.showmode = false

vim.o.fileformats = { "unix", "dos" } -- Fileformats to use for new files

-- Ask for confirmation when handling unsaved or read-only files
vim.o.confirm = true

vim.o.visualbell = true
vim.o.errorbells = false -- Do not use visual and errorbells
vim.o.history = 500 -- The number of command and search history to keep

-- Use list mode and customized listchars
vim.o.list = true
vim.o.listchars = {
  tab = "→ ",
  extends = "❯",
  precedes = "❮",
  nbsp = "␣",
}

-- Auto-write the file based on some condition
vim.o.autowrite = true
vim.o.autowriteall = true

-- Auto reload file if changed outside nvim
vim.o.autoread = true

-- Show hostname, full path of file and last-mod time on the window title.
-- The meaning of the format str for strftime can be found in
-- http://man7.org/linux/man-pages/man3/strftime.3.html. The function to get
-- lastmod time is drawn from https://stackoverflow.com/q/8426736/6064933
vim.o.title = true
vim.o.titlestring = "%{v:lua.require('utils').get_titlestr()}"

-- Persistent undo even after you close a file and re-open it
vim.o.undofile = true

-- Do not show "match xx of xx" and other messages during auto-completion
-- Do not show search match count on bottom right (seriously, I would strain my
-- neck looking at it). Using plugins like vim-anzu or nvim-hlslens is a better
-- choice, IMHO.
vim.opt.shortmess:append("cS")

vim.o.messagesopt = "hit-enter,history:500,progress:c,timeout:1000,maxheight:2"

-- Completion behaviour
vim.opt.completeopt:append("menuone") -- Show menu even if there is only one item
vim.opt.completeopt:remove("preview") -- Disable the preview window

vim.o.pumheight = 10 -- Maximum number of items to show in popup menu
vim.o.pumblend = 5 -- Pseudo transparency for completion menu
vim.o.pumborder = "single"

vim.o.winblend = 0 -- Pseudo transparency for floating window
vim.o.winborder = "single"

-- Insert mode key word completion setting
vim.opt.complete:append("kspell")
vim.opt.complete:remove { "w", "b", "u", "t" }

vim.o.spelllang = { "en", "cjk" } -- Spell languages
vim.opt.spellsuggest:append("9") -- Show 9 spell suggestions at most

-- Align indent to next multiple value of shiftwidth. For its meaning,
-- see http://vim.1045645.n5.nabble.com/shiftround-option-td5712100.html
vim.o.shiftround = true

vim.o.virtualedit = "block" -- Virtual edit is useful for visual block edit

-- Correctly break multi-byte characters such as CJK,
-- see https://stackoverflow.com/q/32669814/6064933
vim.opt.formatoptions:append("mM")

-- Tilde (~) is an operator, thus must be followed by motions like `e` or `w`.
vim.o.tildeop = true

vim.o.synmaxcol = 250 -- Text after this column number is not highlighted
vim.o.startofline = false

-- External program to use for grep command
if utils.executable("rg") then
  vim.o.grepprg = "rg --vimgrep --no-heading --smart-case --color=never"
  vim.o.grepformat = "%f:%l:%c:%m"
end

-- Enable true color support. Do not set this option if your terminal does not
-- support true colors! For a comprehensive list of terminals supporting true
-- colors, see https://github.com/termstandard/colors and https://gist.github.com/XVilka/8346728.
vim.o.termguicolors = true

-- Set up cursor color and shape in various mode, ref:
-- https://neovim.io/doc/user/faq/#_how-to-change-cursor-color-in-the-terminal%3f
vim.o.guicursor =
  "n-v:block-Cursor/lCursor,i-c-ci-ve:ver50-blinkwait50-blinkoff100-blinkon175-Cursor2/lCursor2,r-cr:hor20,o:hor20"

vim.o.signcolumn = "yes:1"
vim.o.colorcolumn = "100"

-- Remove certain character from file name pattern matching
vim.opt.isfname:remove { "=", "," }

-- diff options
vim.o.diffopt = {
  "vertical", -- Show diff in vertical position
  "filler", -- Show filler for deleted lines
  "closeoff", -- Turn off diff when one file window is closed
  "context:3", -- Context for diff
  "internal",
  "indent-heuristic",
  "algorithm:histogram",
}
-- inline diff makes changes in a line more noticeable, the author suggests to
-- remove linematch option if you use inline option, see also
-- https://www.reddit.com/r/neovim/comments/1myfvla/comment/najy4s3/
vim.opt.diffopt:append("inline:char")

vim.o.wrap = false -- Do not wrap
vim.o.ruler = false

vim.o.showcmdloc = "statusline"
