hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1.25",
})

hl.monitor({
	output = "DP-2",
	mode = "preferred",
	position = "auto",
	scale = "1.5",
	mirror = "DP-1",
})

hl.monitor({
	output = "HDMI-1-A",
	mode = "preferred",
	position = "auto",
	scale = "1.5",
	mirror = "DP-1",
})
hl.monitor({
	output = "HDMI-1-A",
	mode = "preferred",
	position = "auto",
	scale = "1.5",
	mirror = "DP-1",
})

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},
})
