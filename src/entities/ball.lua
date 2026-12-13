local Base = require('lib.knife.base')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Ball
---@field sprite Sprite
---@field position Vector
local Ball = Base:extend({
	sprite = Sprite('assets/ball.png', 5, 5, 16),
	position = Vector(0, 0)
})

---@param x number
---@param y number
function Ball:constructor(x, y)
	self.position.x = x
	self.position.y = y
end

return Ball
