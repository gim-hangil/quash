local Entity = require('src.entities.entity')
local Vector = require('lib.vector')
local Sprite = require('src.components.sprite')

---@class Field: Entity
---@field sprite Sprite
---@field position Vector
---@field ball Ball
local Field = Entity:new()

---@param x number
---@param y number
---@param ball Ball
---@return Field
function Field:new(x, y, ball)
	local instance = setmetatable({
		sprite = Sprite:new('assets/field.png'),
		position = Vector(x, y),
		ball = ball,
	}, { __index = self })
	return instance
end

function Field:draw()
	self.sprite:draw(self.position)
end

---@param dt number
function Field:handleBallCollision(dt)

end

return Field
