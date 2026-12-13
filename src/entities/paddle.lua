local Base = require('lib.knife.base')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Paddle: Base
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
---@field isPaddle boolean
local Paddle = Base:extend({
	sprite = Sprite('assets/paddle.png'),
	position = Vector(0, 0),
	velocity = Vector(0, 0),
	isPaddle = true,
})

---@param x number
---@param y number
function Paddle:constructor(x, y)
	self.position.x = x
	self.position.y = y
	self.velocity = Vector(0, 0)
end

return Paddle
