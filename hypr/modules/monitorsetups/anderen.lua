for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end
for i = 6, 9 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-3" })
end
