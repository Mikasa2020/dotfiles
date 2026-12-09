hl.monitor({
	output = "DP-2",
	mode = "2560x1440@320",
	position = "0x0",
	scale = 1,
	transform = 0,
})

-- Keep the secondary display disabled until needed again.
hl.monitor({
	output = "DP-3",
	disabled = true,
})
