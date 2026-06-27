local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.enable_kitty_keyboard = true

config.font = wezterm.font("SF Mono")
config.font_size = 21 

config.enable_tab_bar = false

config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = false

config.window_decorations = "RESIZE"

config.color_scheme = 'Monokai Pro (Gogh)'

config.keys = {
	{
		key = "Enter",
		mods = "SHIFT",
		action = wezterm.action.SendString("\x1b[13;2u"),
	},
}

return config
