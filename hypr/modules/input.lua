hl.config({
	input = {
		kb_layout = "us",
		-- SUPER+SHIFT+SPACE toggles ~/.cache/hypr-dead-keys:
		-- flag on = "intl" (dead keys, Dutch), off = "" (no dead keys, programming)
		kb_variant = io.open(os.getenv("HOME") .. "/.cache/hypr-dead-keys", "r") and "intl" or "",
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
