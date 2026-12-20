local colors = require "colors.colors"
local set_hl = vim.api.nvim_set_hl

local M = {}

--- get a hl color
--- SRC: https://github.com/folke/snacks.nvim/blob/main/lua/snacks/util/init.lua)
--- @param group string|string[] hl group to get color from
--- @param prop? string property to get. Defaults to "fg"
function M.color(group, prop)
  prop = prop or "fg"
  group = type(group) == "table" and group or { group }
  ---@cast group string[]
  for _, g in ipairs(group) do
    local hl = vim.api.nvim_get_hl(0, { name = g, link = false })
    if hl[prop] then return string.format("#%06x", hl[prop]) end
  end
end

M.rainbow = {
  count = vim.g.hl_rainbow_count or 6,
  names = {
    indent = {},
    delimiters = {},
  },
}

local rb = M.rainbow

-- populate the names
for i = 1, M.rainbow.count do
  table.insert(rb.names.indent, "RainbowIndent" .. i)
  table.insert(rb.names.delimiters, "RainbowDelimiter" .. i)
end

---@alias rainbowHighlightOpts {base: string | nil, bg: string | nil, fg: string | nil, bg_alpha: number | nil, fg_alpha: number | nil}

---sets rainbow highlight groups for indents, delimiters, headlines, etc.
---@param opts rainbowHighlightOpts
function M.rainbow.set_hl_groups(opts)
  local _opts = vim.tbl_deep_extend("force", {
    base = "#0058ff",
    bg = "#000000",
    fg = "#ffffff",
    bg_alpha = 0.2,
    fg_alpha = 0.2,
  }, opts, vim.g.hl_rainbow or {})

  local rb_colors = colors.generate_rainbow_from_hex(M.rainbow.count, _opts.base)

  for i, v in ipairs(rb_colors) do
    local dim = colors.blend(v, _opts.bg_alpha, _opts.bg)
    local bright = colors.blend(v, _opts.fg_alpha, _opts.fg)

    set_hl(0, "RainbowIndent" .. i, { fg = dim, bold = false })
    set_hl(0, "RainbowDelimiter" .. i, { fg = bright, bold = false })
  end

  -- set markview hls
  -- SEE: https://github.com/OXY2DEV/markview.nvim/wiki#-highlight-groups

  local mv_rb = colors.generate_rainbow_from_hex(7, _opts.base)
  for i, v in ipairs(mv_rb) do
    -- markview hls start at 0
    -- local idx = i - 1
    local idx = i
    local dim = colors.blend(v, _opts.bg_alpha, _opts.bg)
    -- local bright = colors.blend(v, _opts.fg_alpha, _opts.fg)
    local bright = v
    set_hl(0, "@OrgTSHeadlineLevel" .. i, { fg = bright })
    set_hl(0, "Headline" .. i, { fg = bright })
    set_hl(0, "MarkviewPalette" .. idx, { bg = dim, fg = bright })
    set_hl(0, "MarkviewPalette" .. idx .. "Sign", { fg = bright })
    set_hl(0, "MarkviewPalette" .. idx .. "Fg", { fg = bright })
    set_hl(0, "MarkviewPalette" .. idx .. "Bg", { bg = dim })
  end
end

-- add colorscheme tweaks
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    local normal_bg = M.color("Normal", "bg") or "#000000"
    local normal_fg = M.color("Normal", "fg") or "#ffffff"
    local function_fg = M.color("Function", "fg")

    -- set rainbow highlights
    M.rainbow.set_hl_groups {
      base = function_fg,
      bg = normal_bg,
      fg = normal_bg,
      bg_alpha = 0.3,
      fg_alpha = 0.8,
    }

    for _, v in pairs {
      "DiagnosticVirtualTextHint",
      "DiagnosticVirtualTextWarn",
      "DiagnosticVirtualTextError",
      "DiagnosticVirtualTextInfo",
    } do
      set_hl(0, v, { fg = M.color(v), bg = "NONE", italic = true })
    end

    for _, v in pairs {
      "DiagnosticUnderlineWarn",
      "DiagnosticUnderlineError",
    } do
      set_hl(0, v, {
        fg = "NONE",
        bg = "NONE",
        sp = M.color(v, "sp"),
        undercurl = true,
        cterm = { undercurl = true },
      })
    end

    for _, v in pairs {
      "DiagnosticUnderlineOk",
      "DiagnosticUnderlineHint",
      "DiagnosticUnderlineInfo",
    } do
      set_hl(0, v, {
        fg = "NONE",
        bg = "NONE",
        sp = colors.blend(M.color(v, "sp"), 0.75, normal_bg),
        underdotted = true,
        cterm = { underdotted = true },
      })
    end

    set_hl(0, "DiagnosticUnnecessary", {
      sp = colors.blend(normal_fg, 0.1, normal_bg),
      underline = true,
      cterm = { underline = true },
    })

    -- set the gitsigns inline highlights
    set_hl(0, "GitSignsDeleteInline", { bg = M.color "DiffDelete" })
    set_hl(0, "GitSignsAddInline", { bg = M.color "DiffAdd" })
    set_hl(0, "GitSignsChangeInline", { bg = M.color "DiffChange" })

    -- set the visual whitespace hl text to a slightly darker color than comments
    set_hl(0, "VisualNonText", {
      fg = colors.blend(M.color("Comment", "fg"), 0.5, normal_bg),
    })
  end,
})

return M
