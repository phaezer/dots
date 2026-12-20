
-- NOTE: adds multiple cursor capabilities
---@type LazySpec
return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  config = function()
    local mc = require "multicursor-nvim"
    mc.setup()

    local set = vim.keymap.set

    -- Add or skip cursor above/below the main cursor.
    set({ "n", "x" }, "<C-up>", function() mc.lineAddCursor(-1) end, { desc = "Add cursor above" })
    set({ "n", "x" }, "<C-down>", function() mc.lineAddCursor(1) end, { desc = "Add cursor below" })
    set({ "n", "x" }, "<Leader><C-up>", function() mc.lineSkipCursor(-1) end, { desc = "Skip cursor above" })
    set({ "n", "x" }, "<Leader><C-down>", function() mc.lineSkipCursor(1) end, { desc = "Skip cursor below" })

    -- Add or skip adding a new cursor by matching word/selection
    set({ "n", "x" }, "<Leader>n", function() mc.matchAddCursor(1) end, { desc = "Add cursor by match" })
    set({ "n", "x" }, "<Leader>s", function() mc.matchSkipCursor(1) end, { desc = "Skip cursor by match" })
    set({ "n", "x" }, "<Leader>N", function() mc.matchAddCursor(-1) end, { desc = "Add cursor by match (reverse)" })
    set({ "n", "x" }, "<Leader>S", function() mc.matchSkipCursor(-1) end, { desc = "Skip cursor by match (reverse)" })

    -- Add and remove cursors with control + left click.
    set("n", "<C-leftmouse>", mc.handleMouse)
    set("n", "<C-leftdrag>", mc.handleMouseDrag)
    set("n", "<C-leftrelease>", mc.handleMouseRelease)

    -- Disable and enable cursors.
    set({ "n", "x" }, "<C-q>", mc.toggleCursor)

    -- Mappings defined in a keymap layer only apply when there are
    -- multiple cursors. This lets you have overlapping mappings.
    mc.addKeymapLayer(function(layerSet)
      -- Select a different cursor as the main one.
      layerSet({ "n", "x" }, "<C-left>", mc.prevCursor)
      layerSet({ "n", "x" }, "<C-right>", mc.nextCursor)

      -- Delete the main cursor.
      layerSet({ "n", "x" }, "<Leader>x", mc.deleteCursor)

      -- Enable and clear cursors using escape.
      layerSet("n", "<esc>", function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end)
    end)

    -- Customize how cursors look.
    local hl = vim.api.nvim_set_hl
    hl(0, "MultiCursorCursor", { reverse = true })
    hl(0, "MultiCursorVisual", { link = "Visual" })
    hl(0, "MultiCursorSign", { link = "SignColumn" })
    hl(0, "MultiCursorMatchPreview", { link = "Search" })
    hl(0, "MultiCursorDisabledCursor", { reverse = true })
    hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
    hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
  end,
}
