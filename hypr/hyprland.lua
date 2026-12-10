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
