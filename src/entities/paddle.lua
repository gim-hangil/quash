local Base = require('lib.knife.base')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

local Paddle = Base:extend({
	sprite = Sprite('assets/paddle.png'),
	position = Vector(0, 0),
})

---@param x number
---@param y number
function Paddle:constructor(x, y)
	self.position.x = x
	self.position.y = y
end

return Paddle
