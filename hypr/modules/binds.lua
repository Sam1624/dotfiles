local mainMod = "SUPER"
local fileManager = "nautilus"
local terminal = "kitty"

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- hl.bind(
-- 	mainMod .. " + SHIFT + M",
-- 	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
-- )

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("uwsm stop"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("qs ipc call launcher toggle"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("flameshot gui"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + Y", hl.dsp.window.pin())
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("qs ipc call power toggle"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("skwd-wall-v2"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("qs ipc call notifications toggle"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("kitty --class clipse -e 'clipse'"))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("qs ipc call launcher links"))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("qs ipc call settings toggle"))
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("qs ipc call settings open tasks"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("Telegram"))
-- hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("~/my_scripts/insert_text"))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("bash -c 'sleep 0.3 && wl-paste --no-newline | wtype -d 10 -'"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("~/.config/quickshell/scripts/lock.sh"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("qs ipc call binds toggle"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("kitty --class nmtui 'nmtui'"))
hl.bind(mainMod .. " + N", hl.dsp.window.swap({ prev = true }))
hl.bind(mainMod .. " + right", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + left", hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + up", hl.dsp.layout("fit visible"))
-- hl.bind("XF86Launch2", hl.dsp.exec_cmd("firefox https://music.yandex.uz/"))
hl.bind("XF86Launch2", hl.dsp.exec_cmd("~/Apps/Ferdium-linux-7.2.4-nightly.3/ferdium"))
-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
-- Swap windows with mainMod + arrow keys
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i, follow = true }))
end

hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "r+1" }))
hl.bind(mainMod .. " + COMMA", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mainMod .. " + SHIFT + COMMA", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + EQUAL", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + EQUAL", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Change workspaces with mouse
hl.bind("mouse:275", hl.dsp.focus({ workspace = "r-1" }))
hl.bind("mouse:276", hl.dsp.focus({ workspace = "r+1" }))
-- hl.bind("mouse:276", hl.dsp.exec_cmd("firefox https:")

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
