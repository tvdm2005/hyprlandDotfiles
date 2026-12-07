for i = 1, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end
for i = 11, 22 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-3" })
end
for i = 15, 22 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "HEADLESS-2" })
end
