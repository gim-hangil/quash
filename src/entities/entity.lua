local Base = require('lib.knife.base')

---@class Entity: Base
---@field position Vector
---@field sprite Sprite
---@field extend fun(self, ...): Entity
---@overload fun(): Entity
local Entity = Base:extend()

---@param dt number
function Entity:update(dt)
end

function Entity:draw()
end

return Entity
