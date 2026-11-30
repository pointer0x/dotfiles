--- Behavior is code. Variation is data. ---
local core = require("core")

local gallery_motion_keys = {
    g = "first",
    ["Shift+g"] = "last",
    h = "left",
    l = "right",
    j = "down",
    k = "up"
}
local viewer_motion_keys = {
    h = "prev", l = "next",
    g = "first", ["Shift+g"] = "last",
}

local function marked_paths()
    local paths = {}
    for _, e in ipairs(swayimg.imagelist.get()) do
        if e.mark then paths[#paths + 1] = e.path end
    end
    return paths
end

local function target_paths(mode)
    local paths = marked_paths()
    if #paths == 0 then
        local image = mode.get_image()
        if image then paths[1] = image.path end
    end
    return paths
end

local function with_target_paths(mode, fn)
    local paths = target_paths(mode)
    if #paths > 0 then fn(paths) end
end


-- == Common Keybindings =======================
for _, mode in ipairs({ swayimg.viewer, swayimg.gallery }) do
    -- Exit
    mode.on_key("q", function() swayimg.exit(0) end)

    -- Mark Image
    mode.on_key("space", function() mode.mark_image() end)

    -- Copy Image
    mode.on_key("y", function()
        with_target_paths(mode, core.clipboard.copy_as_uri_list)
    end)

    -- Copy Image Path
    mode.on_key("Shift+y", function()
        with_target_paths(mode, function (paths)
            core.clipboard.copy_as_text(table.concat(paths, "\n"))
        end)
    end)

    -- Delete Image
    mode.on_key("Shift+d", function ()
        with_target_paths(mode, function (paths)
            for _, p in ipairs(paths) do os.remove(p) end
        end)
    end)

    -- XDG open
    mode.on_key("Shift+Return", function ()
        local image = mode.get_image()
        if image then
            os.execute("xdg-open " .. core.sh.sh_quote(image.path) .. " &")
        end
    end)
end

-- == Gallery Keybindings =====================

-- === Motion ===
for key, dir in pairs(gallery_motion_keys) do
    swayimg.gallery.on_key(key, function ()
        swayimg.gallery.select(dir)
    end)
end

-- == Viewer Keybindings ======================
-- === Motion ===
for key, dir in pairs(viewer_motion_keys) do
    swayimg.viewer.on_key(key, function() swayimg.viewer.open(dir) end)
end
