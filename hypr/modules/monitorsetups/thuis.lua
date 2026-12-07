-- At home the Philips is on DP-4; its HDMI input (HDMI-A-3) only mirrored eDP-1.
-- Keeping it off also lets HEADLESS-2 get monitor ID 3, which HyprPanel needs for the HP's bar.
hl.monitor({ output = "HDMI-A-3", disabled = true })

for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = ExternalMonitor })
end
for i = 15, 18 do
	hl.workspace_rule({ workspace = tostring(i), monitor = ExternalMonitor })
end

for i = 6, 8 do
	hl.workspace_rule({ workspace = tostring(i), monitor = VerticalMonitor })
end
for i = 11, 14 do
	hl.workspace_rule({ workspace = tostring(i), monitor = VerticalMonitor })
end

for i = 9, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end

for i = 19, 22 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "HEADLESS-2" })
end
