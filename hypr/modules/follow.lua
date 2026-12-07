-- "Follow me" window: SUPER + T marks the focused window; from then on it
-- moves along to every workspace you switch to. Press SUPER + T again
-- (on any window) to stop. Works for tiled and floating windows.

local mainMod = "SUPER"
local followAddr = nil -- address of the window that follows you

local function notify(text)
	hl.notification.create({ text = text, timeout = 1500 })
end

hl.bind(mainMod .. " + T", function()
	if followAddr then
		followAddr = nil
		notify("Follow: off")
		return
	end
	local win = hl.get_active_window()
	if not win then
		return
	end
	followAddr = win.address
	notify("Follow: " .. (win.class ~= "" and win.class or win.title))
end)

hl.on("workspace.active", function()
	if not followAddr then
		return
	end
	local win = hl.get_window("address:" .. followAddr)
	if not win then -- window is gone
		followAddr = nil
		return
	end
	local ws = hl.get_active_workspace()
	if not ws or ws.special or (win.workspace and win.workspace.name == ws.name) then
		return
	end
	-- remember what should have focus on this workspace, so the tracked
	-- window doesn't steal it when it arrives
	local keep = hl.get_active_window()
	if keep and keep.address == followAddr then
		keep = nil
	end
	keep = keep or ws.last_window
	if keep and keep.address == followAddr then
		keep = nil
	end

	-- remember where the cursor is, so moving/refocusing doesn't warp it
	local cursor = hl.get_cursor_pos()

	hl.dispatch(hl.dsp.window.move({ workspace = ws.name, window = "address:" .. followAddr }))

	if keep then
		hl.dispatch(hl.dsp.focus({ window = "address:" .. keep.address }))
	end

	if cursor then
		hl.dispatch(hl.dsp.cursor.move({ x = cursor.x, y = cursor.y }))
	end
end)

hl.on("window.close", function(win)
	if win and win.address == followAddr then
		followAddr = nil
	end
end)
