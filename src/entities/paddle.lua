local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.vector')

---@class Paddle: Entity
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
---@field ball Ball
local Paddle = Entity:new()

---@param x number
---@param y number
---@param ball Ball
---@return Paddle
function Paddle:new(x, y, ball)
	local instance = setmetatable({
		sprite = Sprite:new('assets/paddle.png'),
		position = Vector(x, y),
		velocity = Vector(0, 0),
		ball = ball,
	}, { __index = self })
	return instance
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
	local w, h = self.sprite.size.x, self.sprite.size.y
	local bx, by = self.ball.position:unpack()
	local bw, bh = self.ball.sprite.size.x, self.ball.sprite.size.y
	if x - w / 2 < bx + bw / 2 and x + w / 2 > bx - bw / 2 and
		y - h / 2 < by + bh / 2 and y + h / 2 > by - bh / 2 then
		self.ball.velocity.y = -self.ball.velocity.y
	end
end

return Paddle
