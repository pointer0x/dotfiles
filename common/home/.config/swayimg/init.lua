local dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/swayimg/"
package.path = dir .. "?.lua;" .. dir .. "?/init.lua;" .. package.path

require("options")
require("keybindings")
