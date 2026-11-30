local sh = require("core.shell")
local M = {}

---@param path string
---@return string
local function path_to_uri(path)
    local encoded = path:gsub("[^%w/%-%._~]", function(c)
        return string.format("%%%02X", c:byte())
    end)
    return "file://" .. encoded
end

---@param files_list string[]
---@return boolean
function M.copy_as_uri_list(files_list)
    local parts = {}

    for _, file in ipairs(files_list) do
        parts[#parts + 1] = path_to_uri(file) .. "\r\n"
    end

    local ok = os.execute(
        "wl-copy -t text/uri-list -- " .. sh.sh_quote(table.concat(parts))
    )
    return ok == true
end

---@param text string
---@return boolean
function M.copy_as_text(text)
    local ok = os.execute(
        "wl-copy -t text/plain -- " .. sh.sh_quote(text)
    )
    return ok == true
end

return M
