local home = os.getenv("HOME")
package.path = home .. "/.config/hypr/modules/?.lua;" .. package.path

require("autostart")
require("monitors")
require("environment")
require("variables")
require("animations")
require("input")
require("binds")
require("windowrules")

-- Overrides written by the kasumi settings window (missing until it saves one)
pcall(dofile, home .. "/.config/hypr/kasumi-settings.lua")
