hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@144",
	position = "0x0",
	scale = "1.25",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1366x768@59.96",
	position = "auto",
	scale = "1",
	mirror = "eDP-1",
})

hl.monitor({
	output = "DP-2",
	mode = "preferred",
	position = "auto",
	scale = "1.5",
	mirror = "eDP-1",
})

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1",
})

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},
})
