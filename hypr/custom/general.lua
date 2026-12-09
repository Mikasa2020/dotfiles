-- Personal overrides restored from the pre-Lua configuration.
hl.config({
	cursor = {
		no_warps = false,
		warp_on_change_workspace = 2,
		warp_on_monitor_change = 2,
	},
	-- Avoid display mode/profile changes when Chrome enters fullscreen.
	render = {
		cm_auto_hdr = 0,
		send_content_type = false,
	},
	general = {
		gaps_in = 3,
		gaps_out = 4,
		border_size = 0,
		gaps_workspaces = 0,
		float_gaps = 7,
		snap = {
			enabled = false,
			window_gap = 3,
			monitor_gap = 6,
			respect_gaps = true,
		},
	},
	decoration = {
		rounding_power = 3,
		rounding = 15,
		inactive_opacity = 1,
		blur = {
			enabled = true,
			xray = false,
			special = false,
			new_optimizations = true,
			size = 6,
			passes = 2,
			brightness = 0.62,
			noise = 0.02,
			contrast = 1,
			vibrancy = 0.17,
			vibrancy_darkness = 0.1,
			popups = false,
			popups_ignorealpha = 0.6,
			input_methods = true,
			input_methods_ignorealpha = 0.2,
		},
		shadow = {
			enabled = true,
			range = 10,
			offset = { 0, 0 },
			render_power = 3,
			color = "rgba(00000070)",
			color_inactive = "rgba(00000070)",
			scale = 1,
		},
		dim_inactive = false,
		dim_strength = 0.07,
		dim_special = 0.25,
	},
	input = {
		accel_profile = "flat",
		force_no_accel = true,
		sensitivity = 0,
	},
	debug = {
		vfr = true,
	},
})

hl.curve("expressiveFastSpatial", {
	type = "bezier",
	points = { { 0.16, 1 }, { 0.3, 1 } },
})

hl.animation({
	leaf = "windowsOut",
	enabled = true,
	speed = 2,
	bezier = "emphasizedAccel",
	style = "popin 90%",
})

hl.animation({
	leaf = "border",
	enabled = true,
	speed = 4,
	bezier = "emphasizedDecel",
})

hl.animation({
	leaf = "fadeSwitch",
	enabled = true,
	speed = 1,
	bezier = "standardDecel",
})

hl.curve("workspaceCustom", {
	type = "bezier",
	points = { { 0.15, 0.8 }, { 0.1, 1 } },
})

hl.curve("apple_spring", {
	type = "spring",
	mass = 2,
	stiffness = 800,
	damping = 55,
})

hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 2,
	bezier = "workspaceCustom",
	style = "slides",
})
