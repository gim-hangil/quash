local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Ball: Entity
---@field sprite Sprite
---@field position Vector
local Ball = Entity:extend()

---@param x number
---@param y number
function Ball:constructor(x, y)
	self.sprite = Sprite('assets/ball.png', 5, 5, 16)
	self.position = Vector(x, y)
end

---@param dt number
function Ball:update(dt)
	self.sprite:update(dt)
end

function Ball:draw()
	self.sprite:draw(self.position)
end

return Ball
