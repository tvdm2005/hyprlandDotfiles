-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

VerticalMonitor = "DP-5"
ExternalMonitor = "DP-4"

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60",
	position = "0x0",
	scale = 1,
})

-- Virtual monitor for Sunshine (extend to the HP)
hl.monitor({
	output = "HEADLESS-2",
	mode = "1920x1080@60",
	--	position = "-1920x1080",
	position = "1920x0",
	scale = 1.25,
	transform = 2,
	--mirror = ExternalMonitor,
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

-- HDMI mirroring is toggled with SUPER+P (flag file ~/.cache/hypr-mirror-hdmi)
local hdmiMirrorFile = io.open(os.getenv("HOME") .. "/.cache/hypr-mirror-hdmi", "r")
local hdmiMirror = hdmiMirrorFile ~= nil
if hdmiMirrorFile then
	hdmiMirrorFile:close()
end

hl.monitor({
	output = "HDMI-A-3",
	mode = "1920x1080@60",
	position = "auto",
	scale = 1,
	mirror = hdmiMirror and "eDP-1" or nil,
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

-- Workspace rules per setup, toggled with SUPER+SHIFT+P (flag file ~/.cache/hypr-monitor-mode)
-- Also available: require("modules.monitorsetups.laptoponly")
local monitorModeFile = io.open(os.getenv("HOME") .. "/.cache/hypr-monitor-mode", "r")
if monitorModeFile then
	monitorModeFile:close()
	require("modules.monitorsetups.anderen")
else
	require("modules.monitorsetups.thuis")
end
