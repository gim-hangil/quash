local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Paddle: Entity
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
local Paddle = Entity:extend()

---@param x number
---@param y number
function Paddle:constructor(x, y)
	self.sprite = Sprite('assets/paddle.png')
	self.position = Vector(x, y)
	self.velocity = Vector(0, 0)
end

---@param dt number
function Paddle:update(dt)
	self.sprite:update(dt)
	if love.keyboard.isDown('left') then
		self.velocity = (self.velocity - Vector(dt, 0) * 192):trimmed(48)
	elseif love.keyboard.isDown('right') then
		self.velocity = (self.velocity + Vector(dt, 0) * 192):trimmed(48)
	else
		self.velocity = self.velocity:trimmed(self.velocity:len() - dt * 128)
	end
	self.position = self.position + dt * self.velocity
end

function Paddle:draw()
	self.sprite:draw(self.position)
end

return Paddle
