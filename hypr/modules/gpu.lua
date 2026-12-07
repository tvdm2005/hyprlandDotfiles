-- ~/.config/hypr/gpu.lua
-- Load from hyprland.lua: require("gpu")

-- ============================================================
-- 1. GPU PRIORITY: iGPU primary, NVIDIA secondary (offload)
-- ============================================================
-- Find your paths: ls -l /dev/dri/by-path/
-- iGPU is typically the one connected to your laptop display
-- cardN numbering is NOT stable across boots, so resolve by PCI address.
-- (by-path names contain ':' which would break the colon-separated list.)
--   00:02.0 = Intel iGPU, 01:00.0 = NVIDIA
local function resolve_card(pci, fallback)
	local ok, p = pcall(io.popen, "readlink -f /dev/dri/by-path/pci-0000:" .. pci .. "-card")
	if ok and p then
		local path = p:read("*l")
		p:close()
		if path and path:match("^/dev/dri/card%d+$") then
			return path
		end
	end
	return fallback
end
local igpu = resolve_card("00:02.0", "/dev/dri/card2")
-- No fallback: in Intel-only mode (gpu-mode integrated) the dGPU is removed.
local dgpu = resolve_card("01:00.0", nil)

-- GPU mode is chosen manually with `gpu intel` / `gpu hybrid` (then reboot).
-- Hybrid: both cards (dGPU needed for HDMI). Intel-only: dGPU is absent.
if dgpu then
	hl.env("AQ_DRM_DEVICES", igpu .. ":" .. dgpu)
else
	hl.env("AQ_DRM_DEVICES", igpu)
end

-- ============================================================
-- 2. NVIDIA OFFLOAD (makes dGPU available to games/apps)
-- ============================================================
-- Do NOT set these globally (they force every app onto the dGPU).
-- Per game, use: prime-run %command%   (or set the three vars in the launch options)
--   __NV_PRIME_RENDER_OFFLOAD=1 __VK_LAYER_NV_optimus=NVIDIA_only __GLX_VENDOR_LIBRARY_NAME=nvidia

-- ============================================================
-- 3. INTEL (iGPU) — video decode & compositor
-- ============================================================
hl.env("LIBVA_DRIVER_NAME", "iHD")
hl.env("VDPAU_DRIVER", "va_gl")

-- ============================================================
-- 4. NVIDIA WORKAROUNDS (hybrid laptop)
-- ============================================================
hl.env("WLR_NO_HARDWARE_CURSORS", "1")
hl.env("WLR_DRM_NO_ATOMIC", "1")
hl.env("__GL_VRR_ALLOWED", "1")

-- ============================================================
-- 5. RENDER SETTINGS
-- ============================================================
hl.config({
	render = {
		direct_scanout = 2, -- auto: use dGPU scanout for fullscreen games
	},
})

-- ============================================================
-- 6. AUTO-DETECT GAMES → enable gamemode
-- ============================================================
local game_classes = {
	-- Add your game window classes here (check with hyprctl clients)
	"steam_app", -- Steam/Proton games
	"lutris", -- Lutris
	"heroic", -- Heroic Games Launcher
	"gamescope", -- Gamescope
	"com.valvesoftware.Steam",
}

local gamemode_active = false

local function is_game(w)
	if w == nil then
		return false
	end
	local class = w.class or ""
	local title = w.title or ""
	-- Match by class
	for _, pattern in ipairs(game_classes) do
		if class:find(pattern, 1, true) then
			return true
		end
	end
	-- Fallback: match by title keywords
	local lower = title:lower()
	if lower:find("game") or lower:find("play") then
		return true
	end
	return false
end

local function enable_gamemode()
	if not gamemode_active then
		hl.exec_cmd("gamemoderun -- gamemode-client set active 1")
		-- or simply: hl.exec("gamemoderun -- true")
		gamemode_active = true
	end
end

local function disable_gamemode()
	if gamemode_active then
		hl.exec_cmd("gamemoderun -- gamemode-client set active 0")
		gamemode_active = false
	end
end

hl.on("window.active", function(w)
	if is_game(w) then
		enable_gamemode()
	else
		disable_gamemode()
	end
end)
