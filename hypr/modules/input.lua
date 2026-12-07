hl.config({
	input = {
		kb_layout = "us",
		-- dead keys (Dutch)
		kb_variant = "intl",
		-- no dead keys (english/programming)
		-- kb_variant = "",
		kb_model = "",
		kb_rules = "",
		kb_options = "caps:swapescape",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-- Sunshine's virtual keyboard: don't swap Esc/Caps, or a remote Esc latches Caps Lock
hl.device({
	name = "libvirtualhid-keyboard",
	kb_options = "",
})
