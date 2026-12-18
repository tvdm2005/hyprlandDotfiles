local mainMod = "SUPER"

local terminal = "kitty"
local fileManager = "dolphin"
local menu = "noctalia msg panel-toggle launcher"
local browser = "zen-browser"
local lock = "noctalia msg session lock"
local discord = "discord"

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd(lock))
hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + S", hl.dsp.window.float({ action = "toggle" }))

-- program launchers
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard")) -- clipboard history

-- window switcher (noctalia): hold Alt, tap Tab to cycle, release Alt to pick
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold all reverse"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(discord))

-- VIM movement for focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

-- window management
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Sreenshots
-- Screenshot a region
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots"))

-- Screenshot active window
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/Screenshots"))

-- Screenshot entire monitor
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m output -o ~/Pictures/Screenshots"))

-- Mode toggles: flip a flag file in ~/.cache and reload.
-- With a label, shows "<label>: on/off" afterwards.
local function toggle(file, label)
	local cmd = "f=~/.cache/" .. file .. "; if [ -e $f ]; then rm $f; s=off; else touch $f; s=on; fi; hyprctl reload"
	if label then
		cmd = cmd .. "; hyprctl notify -1 2000 0 \"" .. label .. ": $s\""
	end
	return hl.dsp.exec_cmd(cmd)
end

-- Toggle mirroring eDP-1 onto HDMI-A-3 (see modules/monitors.lua)
hl.bind(mainMod .. " + P", toggle("hypr-mirror-hdmi", "Mirror HDMI"))
-- Toggle which monitor setup's workspace rules apply (see modules/monitors.lua)
hl.bind(mainMod .. " + SHIFT + P", toggle("hypr-monitor-mode", "Monitor mode"))
-- Toggle keyboard: intl with dead keys / without (see modules/input.lua)
hl.bind(mainMod .. " + SHIFT + SPACE", toggle("hypr-dead-keys"))

-- still left to sort and comment.

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = true }))
end

-- Switch workspaces with mainMod + F1..F10
-- Move active window to a workspace with mainMod + SHIFT + F1..F10
for i = 1, 12 do
	hl.bind(mainMod .. " + F" .. i, hl.dsp.focus({ workspace = i + 10 }))
	hl.bind(mainMod .. " + SHIFT + F" .. i, hl.dsp.window.move({ workspace = i + 10, follow = true }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
