-- Keep blur enabled for XWayland context menus too.
hl.window_rule({
	match = { class = "^()$", title = "^()$" },
	no_blur = false,
})

-- Per-application opacity restored from the pre-Lua configuration.
-- hl.window_rule({
-- 	match = { class = "QQ" },
-- 	opacity = "0.92 override 1 override",
-- })

hl.window_rule({
	match = { class = "Spotify" },
	opacity = "0.95 override 0.85 override",
})

hl.window_rule({
	match = { class = "org.kde.dolphin" },
	opacity = "0.9",
})

hl.config({
	general = {
		col = {
			active_border = "rgba(FFFFFF33)",
			inactive_border = "rgba(FFFFFF15)",
		},
	},
	misc = {
		background_color = "rgba(131314FF)",
	},
})

hl.window_rule({
	match = { pin = 1 },
	border_color = "rgba(bbc8d2AA) rgba(bbc8d277)",
})

-- Keep the bar clear while other Quickshell layers use the shared blur rule.
hl.layer_rule({
	match = { namespace = "^quickshell:bar$" },
	blur = false,
	ignore_alpha = 0,
	xray = false,
})

-- Blur the translucent content panels, but leave full-screen overlays and the bar alone.
hl.layer_rule({
	match = {
		namespace = "^quickshell:(sidebarRight|mediaControls|cheatsheet|wallpaperSelector|notificationPopup|onScreenDisplay|overview)$",
	},
	blur = true,
	ignore_alpha = 0.35,
	xray = false,
})

-- Fcitx5 Input in Xwayland
hl.window_rule({
	match = {
		title = "^Fcitx5 Input Window$",
		xwayland = true,
	},
	no_blur = true,
	no_shadow = true,
	no_anim = true,
	border_size = 0,
	rounding = 0,
})
