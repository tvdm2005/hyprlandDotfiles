for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = ExternalMonitor })
end
for i = 6, 8 do
	hl.workspace_rule({ workspace = tostring(i), monitor = VerticalMonitor })
end
for i = 9, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end
