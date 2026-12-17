local M = {}

function M.merge(...)
    local O = {}
    for _, o in ipairs{...} do
        if o ~= nil then
            for k, v in pairs(o) do
                O[k] = v
            end
        end
    end
    return O
end

return M
