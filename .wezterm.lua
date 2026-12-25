-- Pull in the wezterm API
local wezterm = require("wezterm")
local is_windows = wezterm.target_triple:find("windows", 1, true) ~= nil

-- Window title behavior
wezterm.on("format-window-title", function(tab)
	local pane = tab.active_pane
	local cwd = pane.current_working_dir
	if not cwd then
		return pane.title
	end

	-- Keep the full path; remove the URL-style leading slash before Windows drives.
	local path = cwd.file_path:gsub("^/(%a:)", "%1")
	local title = tab.tab_title
	if title and title ~= "" then
		title = title:gsub("^proj:%s*", "proj:")
		return path .. " (" .. title .. ")"
	end
	return path
end)

-- Default tab title follows the current directory; wt can override it.
wezterm.on("format-tab-title", function(tab)
	if tab.tab_title and tab.tab_title ~= "" then
		return tab.tab_title:gsub("^proj:%s*", "proj:")
	end

	local pane = tab.active_pane
	local cwd = pane.current_working_dir
	if not cwd then
		return pane.title
	end

	local path = cwd.file_path:gsub("[/\\]+$", "")
	return "dir:" .. (path:match("([^/\\]+)$") or cwd.file_path)
end)

-- This will hold the configuration.
local config = wezterm.config_builder()
local act = wezterm.action

-- User configuration
config.color_scheme = "Tokyo Night"
-- config.font = wezterm.font("DejaVuSansM Nerd Font")
config.font = wezterm.font_with_fallback({ "Cousine Nerd Font", "DejaVu Sans Mono" })
config.font_size = 11.0
config.line_height = 1.25
-- On Linux, leave default_prog unset to use the user's normal shell.
if is_windows then
	config.default_prog = { "C:/Windows/System32/WindowsPowerShell/v1.0/powershell.exe" }
end
config.initial_cols = 180
config.initial_rows = 30

-- Render configuration
-- Keep the Windows renderer preference; use the default renderer on Linux.
if is_windows then
	config.front_end = "Software"
end
config.max_fps = 200
-- Available options: "Software", "OpenGL", "WebGpu"

-- Keybindings

config.keys = {
	-- Pane navigation
	{ key = "h", mods = "CTRL|ALT", action = act.ActivatePaneDirection("Left") },
	{ key = "l", mods = "CTRL|ALT", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "CTRL|ALT", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "CTRL|ALT", action = act.ActivatePaneDirection("Down") },
	-- Adjust pane size
	{ key = "h", mods = "SHIFT|ALT", action = act.AdjustPaneSize({ "Left", 5 }) },
	{ key = "j", mods = "SHIFT|ALT", action = act.AdjustPaneSize({ "Down", 5 }) },
	{ key = "k", mods = "SHIFT|ALT", action = act.AdjustPaneSize({ "Up", 5 }) },
	{ key = "l", mods = "SHIFT|ALT", action = act.AdjustPaneSize({ "Right", 5 }) },
	-- Show the launcher in fuzzy selection mode to list and switch workspaces
	{ key = "9", mods = "ALT", action = act.ShowLauncherArgs({ flags = "FUZZY|WORKSPACES" }) },
	-- Select pane to swap with active pane
	{ key = "0", mods = "ALT", action = act.PaneSelect({ mode = "SwapWithActive" }) },
	-- close active pane
	{ key = "w", mods = "CTRL|SHIFT|ALT", action = act.CloseCurrentPane({ confirm = false }) },
	-- copy mode
	{ key = "[", mods = "CTRL", action = act.ActivateCopyMode },
}

-- and finally, return the configuration to wezterm
return config
