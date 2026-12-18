-- Loads every .lua file directly in modules/ automatically, in alphabetical
-- order. Subfolders (like modules/monitorsetups/) are not loaded here;
-- those are required by the modules that need them.
-- A new module only has to be dropped into modules/ to be picked up.

-- Folder of this file (falls back to ~/.config/hypr)
local source = debug.getinfo(1, "S").source
local configDir = source:match("^@(.*)/[^/]*$")
	or ((os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr")

local list = io.popen("find '" .. configDir .. "/modules' -maxdepth 1 -type f -name '*.lua' | sort")
if list then
	for path in list:lines() do
		local name = path:match("([^/]+)%.lua$")
		require("modules." .. name)
	end
	list:close()
end

-- For Noctalia Color templates (last, so the theme colours win over style.lua)
require("noctalia").apply_theme()
