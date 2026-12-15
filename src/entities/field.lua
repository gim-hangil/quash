local Entity = require('src.entities.entity')
local Vector = require('lib.hump.vector')
local Sprite = require('src.components.sprite')

---@class Field: Entity
---@field sprite Sprite
---@field position Vector
---@field ball Ball
local Field = Entity:extend()

---@param x number
---@param y number
---@param ball Ball
function Field:constructor(x, y, ball)
	self.sprite = Sprite('assets/field.png')
	self.position = Vector(x, y)
	self.ball = ball
end

function Field:draw()
	self.sprite:draw(self.position)
end

---@param dt number
function Field:handleBallCollision(dt)

end

return Field
