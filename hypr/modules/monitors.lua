-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

VerticalMonitor = "DP-7"
ExternalMonitor = "DP-6"

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = ExternalMonitor,
	mode = "1920x1080@74.97",
	position = "-1920x0",
	scale = 1,
})

hl.monitor({
	output = VerticalMonitor,
	mode = "1920x1080@60",
	position = "-3010x-525",
	scale = 1,
	transform = 1,
})

hl.monitor({
	output = "HDMI-A-3",
	mode = "preferred",
	position = "auto",
	scale = 2,
	mirror = "eDP-1",
})

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
	-- mirror = "eDP-1",
	-- Then for waybar run
	-- waybar &
	-- disown
})

-- Thuis
require("modules.monitorsetups.thuis")

-- anderen
-- require("modules.monitorsetups.anderen")
