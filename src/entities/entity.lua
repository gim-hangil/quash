local Base = require('lib.knife.base')

---@class Entity: Base
local Entity = Base:extend()

---@param dt number
function Entity:update(dt)
end

function Entity:draw()
end

return Entity
