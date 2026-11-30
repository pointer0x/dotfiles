local M = {}

---@param str string
function M.sh_quote(str)
    return "'" .. str:gsub("'", "\'") .. "'"
end

return M
