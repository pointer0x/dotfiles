local mp = require 'mp'
local msg = require 'mp.msg'
local options = require 'mp.options'

msg.info('Script cut.lua loaded')

local opts = {
    keybind_start = "Alt+a",
    keybind_end = "Alt+e",
    keybind_cut = "Alt+c",
    osd_message_delay = 3
}
options.read_options(opts, "cut")

function osd_message(msg, delay)
    mp.osd_message(msg, delay or opts.osd_message_delay)
end

local start_point
local end_point

mp.add_key_binding(opts.keybind_start, "cut-set-start", function()
    start_point = mp.get_property_number("time-pos")
end)

mp.add_key_binding(opts.keybind_end, "cut-set-end", function()
    end_point = mp.get_property_number("time-pos")
end)

mp.add_key_binding(opts.keybind_cut, "cut-segment", function()
    if not start_point then
        mp.osd_message("start point not defined")
        return
    end

    if not end_point then
        mp.osd_message("end point not defined")
        return
    end

    if end_point <= start_point then
        mp.osd_message("end point must be after start point")
        return
    end

    

end)
