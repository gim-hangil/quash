---@class Entity
---@field position Vector
---@field sprite Sprite
local Entity = {}

---@return Entity
function Entity:new()
	local instance = setmetatable({}, { __index = self })
	return instance
end

---@param dt number
function Entity:update(dt)
end

function Entity:draw()
end

return Entity
