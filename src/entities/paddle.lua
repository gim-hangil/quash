local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Paddle: Entity
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
---@field ball Ball
---@overload fun(x: number, y: number, ball: Ball): Paddle
local Paddle = Entity:extend()

---@param x number
---@param y number
---@param ball Ball
function Paddle:constructor(x, y, ball)
	self.sprite = Sprite('assets/paddle.png')
	self.position = Vector(x, y)
	self.velocity = Vector(0, 0)
	self.ball = ball
end

---@param dt number
function Paddle:update(dt)
	self.sprite:update(dt)
	self:handleInput(dt)
	self:handleBallCollision(dt)
	self.position = self.position + dt * self.velocity
end

function Paddle:draw()
	self.sprite:draw(self.position)
end

---@param dt number
function Paddle:handleInput(dt)
	if love.keyboard.isDown('left') then
		self.velocity = (self.velocity - Vector(dt, 0) * 192):trimmed(48)
	elseif love.keyboard.isDown('right') then
		self.velocity = (self.velocity + Vector(dt, 0) * 192):trimmed(48)
	else
		self.velocity = self.velocity:trimmed(self.velocity:len() - dt * 128)
	end
end

---@param dt number
function Paddle:handleBallCollision(dt)
	local x, y = self.position:unpack()
	local w, h = self.sprite.w, self.sprite.h
	local bx, by = self.ball.position:unpack()
	local bw, bh = self.ball.sprite.w, self.ball.sprite.h
	if x - w / 2 < bx + bw / 2 and x + w / 2 > bx - bw / 2 and
		y - h / 2 < by + bh / 2 and y + h / 2 > by - bh / 2 then
		self.ball.velocity.y = -self.ball.velocity.y
	end
end

return Paddle
