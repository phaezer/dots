---@diagnostic disable: inject-field
-- neovide config
-- only applies when using neovide

if not vim.g.neovide then return end

local g = vim.g

g.neovide_padding_right = 2
g.neovide_padding_left = 2
g.neovide_window_blurred = false

-- rendering
g.neovide_underline_stroke_scale = 1
g.neovide_srgb = true

-- floating windows
-- g.neovide_floating_blur_amount_x = 3.0
-- g.neovide_floating_blur_amount_y = 3.0
g.neovide_floating_shadow = true
g.neovide_floating_z_height = 20
g.neovide_light_angle_degrees = 45
g.neovide_light_radius = 5
g.neovide_floating_corner_radius = 6.0

-- input
g.neovide_hide_mouse_when_typing = true
g.neovide_input_macos_option_key_is_meta = "only_left"

-- cursor
g.neovide_cursor_animation_length = 0.05
g.neovide_cursor_trail_size = 2
g.neovide_cursor_vfx_mode = "pixiedust"
g.neovide_cursor_vfx_particle_lifetime = 0.75
g.neovide_cursor_vfx_particle_highlight_lifetime = 0.3
g.neovide_cursor_vfx_particle_density = 1.0

-- terminal tweaks
vim.opt.termguicolors = true
-- catppuccin palette
g.terminal_color_0 = "#45475a"
g.terminal_color_1 = "#f38ba8"
g.terminal_color_2 = "#a6e3a1"
g.terminal_color_3 = "#f9e2af"
g.terminal_color_4 = "#89b4fa"
g.terminal_color_5 = "#f5c2e7"
g.terminal_color_6 = "#94e2d5"
g.terminal_color_7 = "#bac2de"
g.terminal_color_8 = "#585b70"
g.terminal_color_9 = "#f38ba8"
g.terminal_color_10 = "#a6e3a1"
g.terminal_color_11 = "#f9e2af"
g.terminal_color_12 = "#89b4fa"
g.terminal_color_13 = "#f5c2e7"
g.terminal_color_14 = "#94e2d5"
g.terminal_color_15 = "#a6adc8"

vim.opt.winblend = 100
vim.opt.pumblend = 100
g.neovide_floating_blur_amount_x = 30
g.neovide_floating_blur_amount_y = 30

-- neovide cmd+v = paste, cmd+c = copy
vim.api.nvim_set_keymap("n", "<D-v>", "+p", { noremap = true, silent = true })
vim.api.nvim_set_keymap("i", "<D-v>", "+p", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<D-c>", "+y", { noremap = true, silent = true })
