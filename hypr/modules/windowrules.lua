-- Layers rules
hl.layer_rule({
	match = { namespace = "logout-dialog" },
	animation = "slide down",
})

-- Quickshell animates its own panels; Hyprland's layer fade would fight it
hl.layer_rule({
	name = "quickshell-no-anim",
	match = { namespace = "^qs-.*" },
	no_anim = true,
})

-- Windows rules

hl.window_rule({
	name = "dolphin",
	match = { class = "org.kde.dolphin" },
	no_blur = false,
	opacity = 0.95,
})

hl.window_rule({
	name = "flameshot in the special workspace",
	match = { class = "flameshot" },
	fullscreen = true,
	workspace = "special:magic",
})

-- kasumi settings window (Quickshell FloatingWindow)
hl.window_rule({
	name = "kasumi-settings",
	match = { class = "org.quickshell", title = "^kasumi$" },
	float = true,
	center = true,
	size = { 1120, 740 },
})

hl.window_rule({
	name = "nm-connection-editor",
	match = { class = "nm-connection-editor" },
	float = true,
	center = true,
	size = { 715, 652 },
})

hl.window_rule({
	name = "nmtui",
	match = { class = "nmtui" },
	float = true,
	center = true,
	size = { 900, 750 },
})

hl.window_rule({
	name = "clipse",
	match = { class = "clipse" },
	float = true,
	size = { 715, 652 },
})

hl.window_rule({
	match = { class = "DesktopEditors" },
	float = true,
	center = true,
})

hl.window_rule({
	match = { title = "Telegram" },
	animation = "slide bottom",
})

hl.window_rule({
	name = "pulseaudio",
	match = { class = "org.pulseaudio.pavucontrol" },
	float = true,
})

hl.window_rule({
	name = "picture-in-picture",
	match = { class = "Picture-in-Picture" },
	float = true,
	size = { 960, 540 },
})

hl.window_rule({
	name = "Save file",
	match = { class = "Save file" },
	float = true,
	center = true,
})

hl.window_rule({
	name = "Open File",
	match = { class = "Open File" },
	float = true,
})

hl.window_rule({
	name = "blueman-manager",
	match = { class = "blueman-manager" },
	animation = "popin 80%",
	float = true,
	center = true,
	size = { 800, 800 },
})

hl.window_rule({
	match = { class = "kitty" },
	no_blur = true,
	animation = "popin 70%",
})

hl.window_rule({
	match = { class = "(xdg-desktop-portal-gtk|xdg-desktop-portal-kde|xdg-desktop-portal-hyprland)(.*)" },
	float = true,
})

hl.window_rule({
	match = {
		class = "(polkit-gnome-authentication-agent-1|hyprpolkitagent|org.org.kde.polkit-kde-authentication-agent-1)(.*)$",
	},
	float = true,
})

hl.window_rule({
	match = { class = "CachyOSHello" },
	float = true,
})

hl.window_rule({
	match = { class = "Steam - Self Updater" },
	float = true,
	center = true,
})

hl.window_rule({
	match = { class = "imv|mpv|danmufloat|termfloat|nemo|ncmpcpp" },
	float = true,
	center = true,
})

hl.window_rule({
	match = { class = "thunar|nemo|org.gnome.Nautilus|discord|armcord|webcord|obsidian|code-oss" },
	opacity = 0.9,
})

hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Workspaces rules
hl.workspace_rule({ workspace = "10", layout = "scrolling" })

hl.workspace_rule({
	workspace = "special:magic",
	gaps_out = 70,
	gaps_in = 20,
	animation = "slidever",
})
-- Dynamic Rules

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
